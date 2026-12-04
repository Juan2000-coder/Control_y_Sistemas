# AGENTS.md

Coursework repo for "Control y Sistemas" (UNCuyo): unit folders `01-…`–`11-…`, each with `Practica/` (exercises: `.m`, `.c`, `.slx`) and `Teoria/` (PDFs). The only active development area is `Proyecto_Final/` — a 6-DOF REMUS AUV Simulink model. Comments, docs, and commit messages are in Spanish.

## Active project: `Proyecto_Final/Simulink/`

- `modelo_no_lineal_sim.slx` — the model (MATLAB/Simulink **R2020a**).
- `modelo_no_lineal.m` — init script (parameters, conventions). `tests/run_scenario.m` runs it via `evalin` before simulating.
- `tests/run_scenario.m` — the single scenario runner; scenarios: `surge_roll`, `surge_coast`, `rest` (read the file for exact initial conditions and inputs). It **hardcodes Windows paths** (`C:/Users/juan/…`) to the init script and model — do not change or "fix" them; report the paths if MATLAB cannot find a file.
- `tests/inspect_logs.m` — lists/retrieves signals from `out.logsout` only. The model uses Simulink Signal Logging; there are no `To Workspace` blocks.
- Results land in `tests/results/latest_<scenario>.mat` (created at runtime, gitignored via `*.mat`). Load it to inspect other signals instead of re-running the simulation.
- `*_remus.m` scripts (`added_mass_remus`, `crossflow_drag_remus`, `fin_lift_coefficients_remus`, …) are standalone derivation scripts (`clear; clc;` at top). The `.slx` does **not** call them — their results were transcribed by hand into the init script/model.

## Running MATLAB (from WSL)

MATLAB R2020a is installed on Windows; invoke it as `matlab.exe` from WSL, launched from the repo root:

```bash
PROJECT_DIR="$(pwd)/Proyecto_Final/Simulink"
WIN_PROJECT_DIR="$(wslpath -m "$PROJECT_DIR")"
matlab.exe -batch "addpath('$WIN_PROJECT_DIR/tests'); out = run_scenario('surge_roll'); inspect_logs(out);"
```

Run one scenario at a time; never edit the `.slx` during validation. If `matlab.exe`, the license, or Simulink fails, report the exact error — never claim a simulation ran.

## Repo skills (load before touching the model)

`.opencode/skills/` contains two skills that are the source of truth for model work:

- `simulink-model-review` — static, read-only review of an `.slx` (unzip the package, parse XML; never execute extracted code or repackage the file).
- `simulink-model-test` — run and analyze one integration scenario.

Both require reading the project docs in `Proyecto_Final/investigacion/conocimientos-previos/` first (they say to skip the `para-humanos/` subfolder). The skills contain path typos (`.Proyecto_Final/…`, `invetigacion`); the real path is `Proyecto_Final/investigacion/conocimientos-previos/`.

## Conventions (AUV model)

- `nu = [u v w p q r]'`, `eta = [x y z phi theta psi]'`; body axes X forward / Y right / Z down; origin at the center of buoyancy; angles in radians.
- Defined in the `modelo_no_lineal.m` header and the conocimientos-previos docs. Do not substitute generic textbook/marine-vehicle conventions; report conflicts instead of silently resolving them.

## Git / tooling quirks

- `.gitignore` ignores `*.mat`, `*.json`, `*.xml`, `*.slxc`, `*.asv`, `*.original`, `*.exe`: new config/data files won't appear in `git status` (older ones are already tracked). Don't commit Simulink build artifacts (`slprj/`, `*.slxc`); stray copies exist at the repo root.
- No lint/test/CI tooling and no package manager. C exercises compile with `gcc` (VS Code build tasks under `02-…/Practica/.vscode/`). The final report is Typst (`Proyecto_Final/Informe/`), but `typst` is not installed.

## Reasoning and Communication Style

- Avoid looping over the same reasoning over and over.
- Use tokens efficiently.
- Use concise, technical and direct language.
- Do not praise, congratulate, or use unnecessary conversational language.
- Point out mistakes, inconsistencies, and unjustified assumptions explicitly.
- Never present assumptions or hypotheses as confirmed facts.
- If required information is missing, ask the user instead of guessing.
- Do not narrate internal reasoning or trivial actions.

### Incremental Work

- Divide complex tasks into small, independent steps.
- Work on one well-defined objective at a time.
- Report relevant findings as soon as they are established.
- Do not repeat reasoning, hypotheses, inspections, or conclusions already documented.
- Maintain a brief record of confirmed findings, rejected hypotheses, and unresolved issues.
- Revisit a previous finding only when new evidence justifies it.
- If an issue cannot be resolved with available evidence, state what is known, what is uncertain, and what evidence is missing. Do not keep trying alternative approaches without a concrete reason.
- After two unsuccessful attempts to resolve the same issue, stop investigating it and report the blocker.
- Leave unresolved issues clearly documented so they can be reviewed later.
- Continue with independent tasks when an unresolved issue does not prevent them.
- Ask the user for input whenever their assumptions, judgment, or external verification are required.
- Do not proceed with a decision that depends on unresolved user input.

### Interaction and Agency

- Act as an assessor/advisor, not an assistant: present findings, options, and recommendations; the user decides and authorizes.
- Execute tasks in atomic steps: perform one well-defined step (e.g. one subsystem of a model review), report it, then stop and wait for the user before continuing.
- Do not bundle an entire multi-step task into a single long response; the user keeps agency and stays aware of every step.
- On detecting a suspected defect or anything needing human review/modification, estimate the cost of verifying it: if it would take significant time or tokens, report it and ask the user before proceeding; if the verification is quick and cheap, perform it yourself right away.

### Reporting and Authorization

- Distinguish clearly between:
  1. Confirmed by inspection or calculation.
  2. Suspected, requiring further verification.
  3. Unresolved due to missing information.
- Keep reports proportional to the task. Prefer concise findings with specific evidence.
- Do not modify models, scripts, parameters, or documentation without explicit authorization.
- Follow the task-specific workflow defined by the applicable skill.