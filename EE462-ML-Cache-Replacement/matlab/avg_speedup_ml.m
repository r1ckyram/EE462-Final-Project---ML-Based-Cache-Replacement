clear;
clc;
close all;

T = readtable('project_summary.csv');

policies = unique(T.Policy,'stable');

avgSpeedup = zeros(length(policies),1);

for i = 1:length(policies)

    rows = strcmp(T.Policy,policies{i});

    avgSpeedup(i) = geomean(T.Speedup(rows));

end

figure('Position',[100 100 1200 600]);

bar(avgSpeedup);

grid on;

ylabel('Geometric Mean Speedup');

xlabel('Replacement Policy');

title('Geometric Mean Speedup Relative to LRU');

xticks(1:length(policies));

xticklabels({
'LRU'
'DRRIP'
'Hawkeye'
'RLR'
'SHiP'
'SRRIP'
});

ylim([0.94 1.03]);

for i = 1:length(avgSpeedup)

    text(i,...
         avgSpeedup(i)+0.002,...
         sprintf('%.3f',avgSpeedup(i)),...
         'HorizontalAlignment','center',...
         'FontWeight','bold');

end
