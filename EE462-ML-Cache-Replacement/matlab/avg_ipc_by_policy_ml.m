clear;
clc;
close all;

T = readtable('project_summary.csv');

policies = unique(T.Policy,'stable');

avgIPC = zeros(length(policies),1);

for i = 1:length(policies)

    rows = strcmp(T.Policy,policies{i});

    avgIPC(i) = mean(T.IPC(rows));

end

figure('Position',[100 100 1200 600]);

b = bar(avgIPC);

grid on;

ylabel('Average IPC');
xlabel('Replacement Policy');

title('Average IPC by Cache Replacement Policy');

xticks(1:length(policies));

xticklabels({
'LRU'
'DRRIP'
'Hawkeye'
'RLR'
'SHiP'
'SRRIP'
});

% Add extra room above bars
ylim([0 0.75]);

% Labels above bars
for i = 1:length(avgIPC)

    text(i,...
         avgIPC(i)+0.008,...
         sprintf('%.4f',avgIPC(i)),...
         'HorizontalAlignment','center',...
         'VerticalAlignment','bottom',...
         'FontSize',10,...
         'FontWeight','bold');

end