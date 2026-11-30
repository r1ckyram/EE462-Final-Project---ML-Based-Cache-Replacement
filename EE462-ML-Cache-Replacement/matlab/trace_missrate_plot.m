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
figure('Position',[100 100 1400 700]);

b = bar(missData);

xlabel('Benchmark Trace', ...
       'FontSize',14, ...
       'FontWeight','bold');

ylabel('LLC Miss Rate', ...
       'FontSize',14, ...
       'FontWeight','bold');

title('LLC Miss Rate Comparison Across Benchmark Traces', ...
      'FontSize',16, ...
      'FontWeight','bold');

xticks(1:length(traces));

xticklabels({
'perlbench'
'mcf'
'lbm'
'omnetpp'
'leela'
'fotonik3d'
});

maxVal = max(missData(:));

ylim([0 maxVal*1.15]);

legend(policies,...
       'Location','best',...
       'FontSize',11);

grid on;

for k = 1:length(b)

    xEndPoints = b(k).XEndPoints;
    yEndPoints = b(k).YEndPoints;

    labels = compose('%.3f',yEndPoints);

    text(xEndPoints,...
         yEndPoints + maxVal*0.015,...
         labels,...
         'HorizontalAlignment','center',...
         'VerticalAlignment','bottom',...
         'FontSize',8,...
         'FontWeight','bold');

end