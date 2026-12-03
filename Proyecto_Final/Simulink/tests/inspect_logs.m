function [time, data] = inspect_logs(out, signalName)
    logs = out.logsout;

    % List available signals
    if nargin < 2 || isempty(signalName)

        fprintf('\nLogged signals:\n');

        for k = 1:logs.numElements
            element = logs.getElement(k);
            fprintf('%s\n', element.Name);
        end

        time = [];
        data = [];
        return;
    end

    % Get selected signal
    element = logs.getElement(signalName);
    values = element.Values;

    % Return original data without modifying it
    if isa(values, 'timeseries')

        time = values.Time;
        data = values.Data;

    else

        error('Unsupported signal format: %s', class(values));

    end

    fprintf('\nSignal: %s\n', signalName);
    fprintf('Number of samples: %d\n', numel(time));
    fprintf('Data dimensions: %s\n', mat2str(size(data)));
end