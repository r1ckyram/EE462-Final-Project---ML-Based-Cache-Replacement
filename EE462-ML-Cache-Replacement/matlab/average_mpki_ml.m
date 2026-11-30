clear;
clc;
close all;

T = readtable('project_summary.csv');

policies = unique(T.Policy,'stable');

avgMPKI = zeros(length(policies),1);

for i = 1:length(policies)

    rows = strcmp(T.Policy,policies{i});

    avgMPKI(i) = mean(T.LLC_MPKI(rows));

end

figure('Position',[100 100 1200 600]);

bar(avgMPKI);

grid on;

ylabel('Average LLC MPKI');
xlabel('Replacement Policy');

title('Average LLC MPKI by Cache Replacement Policy');

xticks(1:length(policies));

xticklabels({
'LRU'
'DRRIP'
'Hawkeye'
'RLR'
'SHiP'
'SRRIP'
});

% Add headroom for labels
ylim([0 16]);

% Labels above bars
for i = 1:length(avgMPKI)

    text(i,...
         avgMPKI(i)+0.25,...
         sprintf('%.2f',avgMPKI(i)),...
         'HorizontalAlignment','center',...
         'VerticalAlignment','bottom',...
         'FontWeight','bold');

end