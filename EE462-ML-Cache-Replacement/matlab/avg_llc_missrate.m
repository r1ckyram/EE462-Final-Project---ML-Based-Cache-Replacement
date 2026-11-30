clear;
clc;
close all;

T = readtable('project_summary.csv', ...
    'VariableNamingRule','preserve');

policies = unique(T.Policy);

avgMiss = zeros(length(policies),1);

for i = 1:length(policies)

    rows = strcmp(T.Policy, policies{i});

    avgMiss(i) = mean(T.LLC_MissRate(rows));

end

figure;

bar(avgMiss);

set(gca,'XTick',1:length(policies));
set(gca,'XTickLabel',policies);

ylabel('Average LLC Miss Rate');
xlabel('Replacement Policy');
title('Average LLC Miss Rate by Cache Replacement Policy');

grid on;

for i = 1:length(avgMiss)

    text(i,avgMiss(i), ...
        sprintf('%.3f',avgMiss(i)), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment','bottom');

end