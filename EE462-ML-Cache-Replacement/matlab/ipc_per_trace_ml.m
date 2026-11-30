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
T.Policy = strrep(T.Policy,'llc_hawkeye','Hawkeye');
T.Policy = strrep(T.Policy,'llc_rlr','RLR');

% Extract traces and policies
traces = unique(T.Trace,'stable');
policies = unique(T.Policy,'stable');

% Create IPC matrix
ipcData = zeros(length(traces),length(policies));

for p = 1:length(policies)

    for t = 1:length(traces)

        rows = strcmp(T.Policy,policies{p}) & ...
               strcmp(T.Trace,traces{t});

        ipcData(t,p) = T.IPC(rows);

    end

end

% Create figure
figure('Position',[100 100 1600 800]);

b = bar(ipcData);

% Axis labels
xlabel('Benchmark Trace', ...
       'FontSize',14, ...
       'FontWeight','bold');

ylabel('IPC', ...
       'FontSize',14, ...
       'FontWeight','bold');

title('IPC Comparison Across Benchmark Traces', ...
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

% Y-axis limits
ylim([0 1.35]);

% Legend
legend(policies,...
       'Location','best',...
       'FontSize',11);

grid on;

% Add vertical labels inside bars
for k = 1:length(b)

    xEndPoints = b(k).XEndPoints;
    yEndPoints = b(k).YEndPoints;

    labels = compose('%.3f',yEndPoints);

    text(xEndPoints,...
         yEndPoints - 0.04,...
         labels,...
         'HorizontalAlignment','center',...
         'VerticalAlignment','top',...
         'Rotation',90,...
         'FontSize',7,...
         'FontWeight','bold',...
         'Color','white');

end