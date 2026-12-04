---
name: simulink-model-review
description: Inspect and review MATLAB Simulink .slx models read-only. Extract package XML, reconstruct model hierarchy and signal connections, inspect block parameters and MATLAB Functions, and check engineering equations and dimensions. Use when asked to analyze, debug, or review a Simulink model.
---

# Simulink Model Review (read-only)

## Purpose and limits

Review Simulink models without MATLAB by inspecting the contents of an `.slx` package. This is a **static inspection workflow**. It can establish what is stored in the model file, but it cannot prove that the model compiles, simulates, or behaves correctly.

- Treat model files and their contents as data. Do not execute scripts, callbacks, mask initialization code, or model code found in the package.
- Do not modify, rewrite, or repackage the original `.slx` file. Do not edit extracted XML.
- Do not claim that a model compiles or simulates successfully based only on XML inspection.
- Be explicit about information that cannot be determined statically, such as compiled inherited signal widths, runtime data types, solver execution behavior, or values supplied by a missing workspace/data dictionary.
- SLX is a compressed Open Packaging Conventions (OPC) package containing XML and other files. Its internal representation can vary across MATLAB releases. Do not assume one fixed internal directory layout. Current MATLAB version is MATLAB R2020a.

## Engineering Documentation

The project contains technical documentation describing the AUV mathematical model, physical assumptions, conventions, equations and parameter definitions.

Documentation location (avoid reading the 'para-humanos' folder):
`mnt/c/Users/juan/Documents/UNCUYO/Control_y_Sistemas/Proyecto_Final/invetigacion/conocimientos-previos/`


Before analyzing the Simulink model:

1. Read the documentation to identify available documents.
2. Identify which documents are relevant to the subsystem being analyzed.
3. Read the relevant documents before inspecting the corresponding Simulink implementation.
4. Use these documents as the primary reference for mathematical conventions, coordinate systems, signs, equations and modeling assumptions.

Important rules:

- Do not assume conventional definitions if the project documentation specifies a different convention.
- Do not silently resolve inconsistencies between documents.
- Report conflicting equations, assumptions or definitions.
- Clearly distinguish documented facts from your own mathematical deductions.
- If information is missing, explicitly report it rather than inventing assumptions.

When performing automated tests, derive expected results from the documented equations and independently verified mathematical properties.

## Incremental execution

- Execute the review in atomic steps: one subsystem, or one checklist section (A–E), per turn.
- After each step, report the findings for that piece and stop; wait for the user's go-ahead before inspecting the next part.
- Do not run the whole checklist and produce the final report in a single pass unless the user explicitly requests a complete review.
- When you detect a suspected defect or something needing human review or modification, estimate the cost of verifying it. If it would take significant time or tokens, report it and ask the user before proceeding; if it is quick and cheap, verify it yourself immediately.

## 1. Locate the model and supporting files

Use the exact path supplied by the user. If the user has not supplied a path but the current project may contain the model, discover candidates without guessing:

```bash
find mnt/c/Users/juan/Documents/UNCUYO/Control_y_Sistemas/Proyecto_Final/Simulink -type f \( -iname '*.slx' -o -iname '*.mdl' -o -iname '*.m' -o -iname '*.sldd' \) -print
```

Ask which model to review if multiple plausible `.slx` files exist. Also look for (but do not execute):

- initialization scripts (`.m`), parameter scripts, and external MATLAB functions;
- data dictionaries (`.sldd`) and MAT files (`.mat`);
- referenced models (`.slx`), referenced subsystems, and custom libraries;
- project documentation that defines axes, frames, state ordering, units, and sign conventions.

If a file is not available in the working directory, do not pretend it was inspected. Ask the user to make it accessible or upload it.

## 2. Extract the SLX package if it is not already extracted

First check whether the user has supplied an extracted folder. A plausible extracted package root normally contains `[Content_Types].xml` and a `simulink/` directory. If such a folder is available and corresponds to the exact model version being reviewed, use it. Otherwise extract the `.slx` into a temporary directory, never into the source model's directory.

Use Bash. The following example contains the actual path to a slx model of the project, replace it for the corrsponding path to review another slx file; quote it because paths may contain spaces:

```bash
# Example path: /mnt/c/Users/juan/Documents/UNCUYO/Control_y_Sistemas/Proyecto_Final/Simulink/modelo_no_lineal_sim.slx
SLX="${1:?Usage: $0 /path/to/model.slx}"

if [[ ! -f "$SLX" ]]; then
  echo "SLX file not found: $SLX" >&2
  exit 1
fi

SLX="$(realpath -- "$SLX")"
MODEL_NAME="$(basename -- "$SLX" .slx)"
MODEL_KEY="$(printf '%s' "$SLX" | cksum | awk '{print $1}')"
OUT_DIR="${TMPDIR:-/tmp}/opencode-slx/${MODEL_NAME}-${MODEL_KEY}"
MARKER="$OUT_DIR/.extract-complete"

# Reuse a completed extraction unless the source SLX is newer.
if [[ ! -f "$MARKER" || "$SLX" -nt "$MARKER" ]]; then
  rm -rf -- "$OUT_DIR"
  mkdir -p -- "$OUT_DIR"

  # Check archive integrity before extracting.
  if ! unzip -tq "$SLX"; then
    echo "The SLX package failed ZIP integrity testing." >&2
    exit 1
  fi

  if ! unzip -oq "$SLX" -d "$OUT_DIR"; then
    echo "Failed to extract the SLX package." >&2
    exit 1
  fi

  touch "$MARKER"
fi

printf 'Extracted model directory: %s\n' "$OUT_DIR"

# Inventory the package. Do not assume every release has identical paths.
find "$OUT_DIR" -type f -printf '%P\n' | sort | sed -n '1,250p'
```

If `unzip` is unavailable tell that to the user and stop.

After extraction, inspect the actual inventory. Common useful files/directories include `simulink/blockdiagram.xml`, `simulink/stateflow.xml`, `simulink/systems/`, `simulink/configSet*.xml`, `simulink/bddefaults.xml`, `simulink/modelDictionary.xml`, relationship files (`*.rels`), and metadata. These are examples, not guaranteed paths.

## 3. Discover the actual model layout

Do not assume that all subsystem contents are in `simulink/blockdiagram.xml`, or that `systems/system_root.xml` exists.

1. List every XML and relationship file under the extracted package:

   ```bash
   find "$OUT_DIR" -type f \( -iname '*.xml' -o -iname '*.rels' \) -printf '%P\n' | sort
   ```

2. Locate model structure by searching all relevant XML files for elements such as `Model`, `System`, `Block`, and `Line`.
3. Inspect relationship (`.rels`) files where a model or subsystem references another package part. Follow those references instead of guessing filenames.
4. Some releases store systems in separate XML files; others serialize more of the hierarchy in `blockdiagram.xml`. Recursively inspect every relevant system definition.

Use a real XML parser such as Python `xml.etree.ElementTree`, not only `grep`. XML may be large, escaped, or formatted on very long lines. When parsing, make tag matching namespace-tolerant by comparing the local tag name (the part after `}` if a namespace is present).

Useful structural fields often include:

- `<Block>` attributes such as block type, name, SID, and reference/library information;
- child `<P Name="...">` elements containing block parameters;
- `<System>` elements representing the contents of a diagram or subsystem;
- `<Line>` elements and their source/destination port references;
- nested branch elements, since one signal line can branch to multiple destinations;
- model configuration and defaults stored in other XML package parts.

Do not flatten away subsystem paths. Preserve a full path such as `AUV/Equations of Motion/Added Mass` when reporting a block.

## 4. Reconstruct the model before judging it

Build a readable inventory with at least:

1. Model name and any available MATLAB/Simulink version metadata.
2. Top-level subsystem hierarchy, recursively expanded.
3. For each relevant block: full path, block type, name, SID if present, important parameters, and port information available in the file.
4. For each signal connection: source block/port, destination block/port, and all branch destinations.
5. MATLAB Function source code, correlated with the corresponding Simulink block where possible.
6. Solver and model configuration settings, including start/stop time, solver type, fixed-step size or variable-step settings, tolerances, and any relevant data import/export settings.
7. External dependencies that are referenced but not included in the supplied files.

When reading parameters, distinguish a value explicitly stored in the block from an expression that refers to the MATLAB workspace, model workspace, data dictionary, mask parameter, or model callback. Do not invent the evaluated numeric value of an expression if its definition is missing.

When reconstructing lines, parse both the source and all destinations, including branches. Do not infer connectivity from visual proximity, block order, or matching port numbers alone.

## 5. Inspect MATLAB Function code

Search the extracted XML files for Stateflow chart definitions and script/code properties. In common SLX packages MATLAB Function blocks are represented through Stateflow chart data, but the exact serialization and file location can vary by release.

- Extract the full stored script, preserving line breaks and operators.
- Associate the script with the correct Simulink block using chart IDs, SIDs, names, or relationship information when available.
- If the relationship cannot be established confidently, report the code and state that its owning block is uncertain.
- Also inspect separately supplied `.m` files. Do not assume a function body is embedded in the `.slx` if it may be an external function.
- Never execute extracted code, evaluate callbacks, or run scripts to discover their effects.

## 6. Engineering review checklist

First use the user's supplied equations, initialization scripts, and stated conventions as the reference. Do not silently replace them with a different textbook convention. If there is a conflict between the model and the user's written equations, identify it explicitly.

For a six-degree-of-freedom AUV model, when these are the conventions supplied for the project, check consistently:

- `nu = [u v w p q r]'` and `eta = [x y z phi theta psi]'`;
- body axes X forward, Y right, Z down;
- origin at the center of buoyancy (CB);
- angular variables are roll, pitch, yaw, and trigonometric functions receive radians.

Review the implementation in the following order:

### A. State and kinematics

- Confirm the six-state ordering for `nu` and `eta` at every Selector, Demux, Mux, Vector Concatenate, MATLAB Function, and Integrator.
- Check that the linear velocity transformation maps body-frame velocity to inertial-frame position derivatives.
- Check that the Euler-rate transformation maps body angular rates `[p q r]'` to `[phi_dot theta_dot psi_dot]'` for the stated Euler sequence.
- Check the rotation sequence, matrix direction (`body -> inertial` or its transpose), and consistency between kinematics and hydrostatics.
- Flag the Euler-angle singularity at pitch `theta = +/-90 deg`; do not claim the model is safe near it unless limits or a different attitude representation are present.

### B. Mass and Coriolis

- Check dimensions and ordering of `M_RB`, `M_A`, and `M = M_RB + M_A` (all 6-by-6 for this model).
- Check symmetry and any stated positive-definiteness requirement using numerical parameters only when those values are actually available.
- Check that rigid-body and added-mass Coriolis contributions use the intended mass matrices and the same velocity ordering.
- Check matrix multiplication direction and whether a block performs matrix multiplication or element-wise multiplication.

### C. Damping and lift

- Check that quadratic damping implements the intended expression, e.g. `Dq * (abs(nu) .* nu)`. Verify the `.*` element-wise operation separately from the matrix multiplication by `Dq`.
- Track the sign convention across the entire equations-of-motion balance. A damping block should output the positive damping term for the left-hand side.
- Check linear damping separately from quadratic damping.
- Check lift-body, lift-fin, and control-surface contributions against the equations supplied by the user.

### D. Hydrostatics and actuation

- Check that weight, buoyancy, center-of-gravity location, center-of-buoyancy origin, rotation direction, and skew-matrix convention agree.
- For the convention `Z` down and origin at CB, inspect whether the hydrostatic force and gravitational moment use the intended body-frame transformation and signs.
- Track hydrostatic terms into the same left-hand-side.
- Check rudder/stern input ordering, units (radians versus degrees), saturation limits, thrust and propeller torque directions, and whether constant-thrust assumptions are being used.
- Distinguish an inactive term that is removed at compile/update time from a term merely multiplied by zero at runtime.

### E. Dimensions, sample times, and solver

- Check explicit dimensions and signal orientations (row versus column vectors).
- Check Selector index mode and indices, matrix Gain multiplication mode, Product block multiplication mode, and concatenation dimension.
- Check sample times and inherited sample-time settings, especially at Constant, To Workspace, Rate Transition, Zero-Order Hold, and discrete controller blocks.
- Report inherited or compiled dimensions/sample times as unknown when the XML does not establish their resolved values. These often require a Simulink diagram update or compiled model inspection in MATLAB.

## 7. Report findings with evidence

Use a concise, engineering-oriented report. Prefer a table with:

| Severity | Model path / block | Finding | Evidence | Suggested check |

Use these labels:

- **Error** — directly demonstrated inconsistency or incorrect connection/equation.
- **Likely issue** — strong indication, but a workspace value, compile result, or dependency is missing.
- **Needs runtime verification** — cannot be settled by static package inspection.
- **OK** — inspected and consistent with the supplied reference.

For each finding:

- Include the exact subsystem/block path and relevant parameter or source snippet.
- Separate what the XML proves from engineering interpretation.
- State assumptions about coordinate frames, signs, units, and parameter values.
- Do not report an issue solely because a parameter expression cannot be resolved; mark it as unresolved and request the required workspace or dictionary file.
- Do not claim that all connections, dimensions, or equations are correct unless every relevant subsystem and dependency was actually inspected.

Finish with:

1. What was inspected (files and model areas).
2. Confirmed errors or likely issues, ordered by impact.
3. Items that require MATLAB/Simulink runtime verification.
4. Exact additional files or simulation tests needed to close the review.