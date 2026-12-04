function out = run_scenario(scenario, stopTime)
    %% PATHS (Windows)
    INIT_SCRIPT = 'C:/Users/juan/Documents/UNCUYO/Control_y_Sistemas/Proyecto_Final/Simulink/modelo_no_lineal.m';
    MODEL_FILE  = 'C:/Users/juan/Documents/UNCUYO/Control_y_Sistemas/Proyecto_Final/Simulink/modelo_no_lineal_sim.slx';

    %% DEFAULTS
    if nargin < 1
        scenario = 'surge_roll';
    end

    if nargin < 2
        stopTime = 30;
    end

    [~, modelName] = fileparts(MODEL_FILE);

    %% INITIALIZATION

    evalin('base', sprintf('run(''%s'')', INIT_SCRIPT));

    u0 = evalin('base', 'u0');
    tau_prop_nominal = evalin('base', 'tau_prop');

    %% INITIAL CONDITIONS

    eta_0 = [0; 0; 5; 0; 0; 0];
    nu_0 = zeros(6,1);
    delta_r0 = 0;
    delta_s0 = 0;
    tau_prop_scenario = zeros(6,1);

    %% SCENARIO SELECTION

    switch lower(scenario)
        case 'surge_roll'
            nu_0 = [u0; 0; 0; 0; 0; 0];
            tau_prop_scenario = tau_prop_nominal;

        case 'surge_coast'
            nu_0 = [u0; 0; 0; 0; 0; 0];

        case 'rest'
            % All initial velocities and actuator inputs are zero.

        otherwise
            error('Unknown scenario: %s', scenario);
    end

    %% SIMULATION

    load_system(MODEL_FILE);

    simIn = Simulink.SimulationInput(modelName);

    simIn = simIn.setVariable('eta_0', eta_0);
    simIn = simIn.setVariable('nu_0', nu_0);
    simIn = simIn.setVariable('delta_r0', delta_r0);
    simIn = simIn.setVariable('delta_s0', delta_s0);
    simIn = simIn.setVariable('tau_prop_0', tau_prop_scenario);

    simIn = simIn.setModelParameter('StopTime', num2str(stopTime));

    out = sim(simIn);

    %% SAVE RESULTS

    testsDir = fileparts(mfilename('fullpath'));
    resultsDir = fullfile(testsDir, 'results');

    if ~exist(resultsDir, 'dir')
        mkdir(resultsDir);
    end

    save(fullfile(resultsDir, ['latest_' scenario '.mat']), 'out');

    fprintf('\nScenario completed: %s\n', scenario);
    fprintf('Results saved in: %s\n', resultsDir);
end