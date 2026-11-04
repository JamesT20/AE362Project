function df = reader_ephemeris(filename, columns)
    % READER_EPHEMERIS reads a JPL Horizons ephemeris file
    % and returns position and velocity data as a numeric table.

    if nargin < 2 || isempty(columns)
        columns = { ...
            'JDTDB', ...
            'Calendar Date (TDB)', ...
            'X', ...
            'Y', ...
            'Z', ...
            'VX', ...
            'VY', ...
            'VZ'};
    end

    % Read file
    content = fileread(filename);

    % Find ephemeris markers
    start_marker = '$$SOE';
    end_marker   = '$$EOE';

    start_index = strfind(content, start_marker);
    end_index   = strfind(content, end_marker);

    if isempty(start_index) || isempty(end_index)
        error('Ephemeris markers not found.');
    end

    % Extract data between markers
    extracted_content = content( ...
        start_index(1) + length(start_marker):end_index(1) - 1);

    % Split into individual lines
    lines = splitlines(string(extracted_content));

    % Remove empty lines
    lines = strip(lines);
    lines(lines == "") = [];

    % Preallocate numeric matrix
    n = numel(lines);
    data = NaN(n, 6);

    % Read each ephemeris record separately
    for i = 1:n

        % Split line by commas
        values = split(lines(i), ',');

        % Horizons CSV format:
        % 1 = JDTDB
        % 2 = Calendar Date
        % 3 = X
        % 4 = Y
        % 5 = Z
        % 6 = VX
        % 7 = VY
        % 8 = VZ
        %
        % Ignore any additional columns.

        if numel(values) < 8
            error('Invalid ephemeris data at line %d.', i);
        end

        data(i, :) = str2double(strip(values(3:8))).';

    end

    % Create table
    variableNames = matlab.lang.makeValidName(columns(3:8));

    df = array2table(data, ...
        'VariableNames', variableNames);

end