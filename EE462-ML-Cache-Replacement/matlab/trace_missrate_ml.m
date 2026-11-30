clear;
clc;
close all;

% Read CSV file
T = readtable('project_summary.csv');

% Rename policies
T.Policy = strrep(T.Policy,'base','LRU');
T.Policy = strrep(T.Policy,'llc_drrip','DRRIP');
T.Policy = strrep(T.Policy,'llc_ship','SHiP');
T.Policy = strrep(T.Policy,'llc_srrip','SRRIP');
T.Policy = strrep(T.Policy,'llc_rlr','RLR');
T.Policy = strrep(T.Policy,'llc_hawkeye','Hawkeye');

% Extract traces and policies
traces = unique(T.Trace,'stable');
policies = unique(T.Policy,'stable');

% Create miss-rate matrix
missData = zeros(length(traces),length(policies));

for p = 1:length(policies)

    for t = 1:length(traces)

        rows = strcmp(T.Policy,policies{p}) & ...
               strcmp(T.Trace,traces{t});

        missData(t,p) = T.LLC_MissRate(rows);

    end

end

% Create figure
figure('Position',[100 100 1600 800]);

b = bar(missData);

% Axis labels
xlabel('Benchmark Trace', ...
       'FontSize',14, ...
       'FontWeight','bold');

ylabel('LLC Miss Rate', ...
       'FontSize',14, ...
       'FontWeight','bold');

title('LLC Miss Rate Comparison Across Benchmark Traces', ...
      'FontSize',16, ...
      'FontWeight','bold');

% Benchmark labels
xticks(1:length(traces));

xticklabels({
'perlbench'
'mcf'
'lbm'
'omnetpp'
'leela'
'fotonik3d'
});

% Auto-scale + padding
maxVal = max(missData(:));

ylim([0 maxVal*1.15]);

% Legend
legend(policies,...
       'Location','best',...
       'FontSize',11);

grid on;

% Add labels
for k = 1:length(b)

    xEndPoints = b(k).XEndPoints;
    yEndPoints = b(k).YEndPoints;

    labels = compose('%.3f',yEndPoints);

    for j = 1:length(yEndPoints)

        if yEndPoints(j) < 0.15

            % Small bars
            text(xEndPoints(j), ...
                 yEndPoints(j) + maxVal*0.01, ...
                 labels(j), ...
                 'HorizontalAlignment','center', ...
                 'VerticalAlignment','bottom', ...
                 'FontSize',7, ...
                 'FontWeight','bold');

        else

            % Larger bars
            text(xEndPoints(j), ...
                 yEndPoints(j) - maxVal*0.04, ...
                 labels(j), ...
                 'HorizontalAlignment','center', ...
                 'VerticalAlignment','top', ...
                 'Rotation',90, ...
                 'FontSize',7, ...
                 'FontWeight','bold', ...
                 'Color','white');

        end

    end

end