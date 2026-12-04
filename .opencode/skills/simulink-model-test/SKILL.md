---
name: simulink-model-test
description: Execute and analyze initial-condition-based integration scenarios of the AUV Simulink model using MATLAB from WSL.
---

# AUV Dynamic Validation

Use this skill to run one AUV integration scenario, inspect the signals logged by the Simulink model, and assess whether the time response is consistent with the project's equations, conventions, and physical assumptions.

## Operating rules

1. Do not edit the `.slx` model during a validation run.
2. Do not silently change physical parameters, signs, coordinate conventions, solver settings, initial conditions, or actuator inputs.
3. Use the single `run_scenario.m` function. Select the scenario by passing its name; do not create a separate simulation script for every scenario.
4. Run one scenario at a time unless the user explicitly requests a batch.
5. Before interpreting results, read the relevant Markdown files under `.Proyecto_Final/investigacion/conocimientos-previos/` (avoid the `para-humanos` folder) and the initialization script `.Proyecto_Final/Simulink/modelo_no_lineal.m`.
6. Preserve the project's conventions: body axes, inertial axes, origin, Euler sequence, sign conventions, and vector ordering. Do not substitute a generic marine-vehicle convention.
7. Use Simulink Signal Logging only. The logged signals are stored in `out.logsout`. Do not expect or use `To Workspace` blocks.
8. Treat the logged signals at subsystem inputs and outputs as evidence. Use them to trace where a discrepancy first appears.
9. Distinguish a confirmed implementation error from a suspicious response or a behavior that cannot be judged without additional assumptions.
10. Do not claim that a simulation passed merely because MATLAB completed without an error.
11. Do not change expected behavior or test criteria just to make a result appear correct.
12. Do not modify the model, scripts, or documentation unless the user explicitly asks for changes.
13. When a suspicious response or suspected defect appears, estimate the cost of the next verification step (time, MATLAB runs, tokens). If it would be significant, report it and ask the user before proceeding; if it is quick and cheap, perform it yourself.

## Run MATLAB from OpenCode in WSL

OpenCode is expected to be launched from the project root. First verify the current directory and MATLAB executable:

```bash
pwd
command -v matlab.exe
```

The Simulink project directory is `.Proyecto_Final/Simulink`. Convert it to a Windows path because MATLAB is installed on Windows:

```bash
PROJECT_DIR="$(pwd)/Proyecto_Final/Simulink"
WIN_PROJECT_DIR="$(wslpath -m "$PROJECT_DIR")"
```

The `run_scenario.m` file contains the hardcoded Windows paths to `modelo_no_lineal.m` and the `.slx` model. Do not replace or infer those paths in Bash. If MATLAB reports a missing file, inspect those two path definitions in `run_scenario.m` and report the problem; do not silently change them.

Run one scenario and list the logged signals:

```bash
matlab.exe -batch "addpath('$WIN_PROJECT_DIR/tests'); out = run_scenario('surge_roll'); inspect_logs(out);"
```

Replace `surge_roll` with the scenario requested by the user. Do not edit `run_scenario.m` merely to select a scenario.

The runner saves the complete `SimulationOutput` to:

`.Proyecto_Final/Simulink/tests/results/latest_<scenario>.mat`

## Inspect logged signals

`inspect_logs.m` works exclusively with Simulink Signal Logging (`logsout`). It has two uses:

List the available logged signal names:

```matlab
inspect_logs(out);
```

Retrieve a signal's time vector and original data array:

```matlab
[time, data] = inspect_logs(out, 'nu');
```

The function returns `Timeseries.Time` and `Timeseries.Data` without squeezing, transposing, normalizing, filtering, interpolating, resampling, or limiting the number of samples. It does not alter the logged data.

After a simulation has run, inspect the saved result without rerunning the simulation. For example:

```bash
RESULT_FILE="$WIN_PROJECT_DIR/tests/results/latest_surge_roll.mat"
matlab.exe -batch "addpath('$WIN_PROJECT_DIR/tests'); S = load('$RESULT_FILE','out'); inspect_logs(S.out);"
```

To retrieve a particular signal from the saved result:

```bash
RESULT_FILE="$WIN_PROJECT_DIR/tests/results/latest_surge_roll.mat"
matlab.exe -batch "addpath('$WIN_PROJECT_DIR/tests'); S = load('$RESULT_FILE','out'); [time, data] = inspect_logs(S.out, 'nu'); disp(size(data)); disp(numel(time));"
```

Use the actual signal names reported by `inspect_logs`. Do not assume a particular data orientation. Check `size(data)` and `numel(time)` before interpreting the dimensions. Keep the original array unchanged; any reshaping or conversion used for a calculation must be performed on a separate temporary variable and must not be described as modifying the logged data.

## Scenario selection

Read `run_scenario.m` to see the currently implemented scenario names and their initial conditions and inputs. The initial scenarios are:

- `surge_roll` — initial surge velocity, zero fin deflections, nominal propeller vector from the initialization script.
- `surge_coast` — initial surge velocity, zero fin deflections, propeller disabled.
- `rest` — zero initial generalized velocity, zero fin deflections, propeller disabled.

These are starting test cases, not guaranteed acceptance tests. Verify that their assumptions match the user's requested experiment before running them.

## Analysis workflow

1. Read the relevant documentation in `.Proyecto_Final/investigacion/conocimientos-previos/` (excluding `para-humanos`) and `.Proyecto_Final/Simulink/modelo_no_lineal.m`.
2. Read `run_scenario.m` and identify the exact initial conditions and inputs for the requested scenario.
3. Confirm that the hardcoded Windows paths in `run_scenario.m` are configured and that the scenario variable names match the model's Constant blocks and external integrator initial-condition ports.
4. Confirm that Signal Logging is enabled and that the model stores the logged Dataset as `logsout`.
5. Run the requested scenario once using the WSL command above.
6. Run `inspect_logs(out)` to discover the actual logged signal names.
7. Retrieve the complete time histories of relevant signals using `[time, data] = inspect_logs(out, 'signal_name')`. Analyze all recorded samples when checking for transient anomalies, unexpected oscillations, discontinuities, or numerical instabilities. Do not rely only on a small selection of printed samples.
8. Compare subsystem inputs and outputs against the documented equations. Trace each discrepancy from the earliest affected subsystem to its downstream effects.
9. Assess the integrated states (`eta`, `nu`) against the initial conditions and the expected coupled dynamics.
10. Do not rerun the scenario merely to inspect another signal; load the saved MAT-file and inspect the required signal from the saved `out` object.

Do not assume that a state remains constant merely because its initial derivative is zero. Evaluate the complete coupled equations and how the state evolves.

## Expected behavior and evidence

For every conclusion, state:

- scenario name and simulation duration;
- logged signal names used;
- observed values or trends from the recorded time histories;
- expected behavior and its basis (project documentation, an independent analytical calculation, or an explicit user assumption);
- whether the finding is confirmed, suspicious, or inconclusive;
- the next targeted signal or test that would distinguish possible causes.

Never infer a correct result only from visual plausibility. Use the model equations and logged inputs/outputs. If logs are missing, state the exact missing names and ask the user to enable or correct Signal Logging; do not edit the Simulink model automatically.

## If MATLAB cannot be executed

If `matlab.exe` is unavailable, the license is unavailable, or Simulink cannot run, do not claim to have simulated the model. Report the exact command/error and continue only with static analysis of files that are actually available.
