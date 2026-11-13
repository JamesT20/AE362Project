function run_all
    projectDir = fileparts(mfilename('fullpath'));
    cd(projectDir);
    scripts = dir('problem*.m');

    for k = 1:numel(scripts)
        [~, name] = fileparts(scripts(k).name);
        outputDir = fullfile(projectDir, 'output', name);
        if ~exist(outputDir, 'dir')
            mkdir(outputDir);
        end

        close all;
        diary(fullfile(outputDir, 'console.txt'));

        try
            run_problem(scripts(k).name);

            figs = findall(groot, 'Type', 'figure');
            for j = 1:numel(figs)
                base = fullfile(outputDir, ...
                    sprintf('figure_%d', figs(j).Number));
                exportgraphics(figs(j), [base '.png'], ...
                    'Resolution', 300);
            end
        catch err
            fprintf(2, '%s\n', getReport(err, 'extended'));
        end

        diary off;
    end
end

function run_problem(scriptName)
    run(scriptName);
end
