clear;
clc;
close all;

T = readtable('project_summary.csv', ...
    'VariableNamingRule','preserve');

policies = unique(T.Policy);

avgMPKI = zeros(length(policies),1);

for i = 1:length(policies)

    rows = strcmp(T.Policy, policies{i});

    avgMPKI(i) = mean(T.LLC_MPKI(rows));

end

figure;

bar(avgMPKI);

set(gca,'XTick',1:length(policies));
set(gca,'XTickLabel',policies);

ylabel('Average LLC MPKI');
xlabel('Replacement Policy');
title('Average LLC MPKI by Cache Replacement Policy');

grid on;

for i = 1:length(avgMPKI)

    text(i,avgMPKI(i), ...
        sprintf('%.2f',avgMPKI(i)), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment','bottom');

end