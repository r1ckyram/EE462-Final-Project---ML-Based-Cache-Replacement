clear;
clc;
close all;

T = readtable('project_summary.csv', ...
    'VariableNamingRule','preserve');

policies = unique(T.Policy);

avgIPC = zeros(length(policies),1);

for i = 1:length(policies)

    rows = strcmp(T.Policy, policies{i});

    avgIPC(i) = mean(T.IPC(rows));

end

figure;

bar(avgIPC);

set(gca,'XTick',1:length(policies));
set(gca,'XTickLabel',policies);

ylabel('Average IPC');
xlabel('Replacement Policy');
title('Average IPC by Cache Replacement Policy');

grid on;

for i = 1:length(avgIPC)

    text(i,avgIPC(i), ...
        sprintf('%.4f',avgIPC(i)), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment','bottom');

end