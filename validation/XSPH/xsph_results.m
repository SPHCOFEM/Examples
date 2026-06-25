clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

id = 0; % display only movie
ib = 1; % draw boundary
iv = [0, 90]; % view angle
iw = 1; % make movie

name = 'liquid_2D_broken_dam_0'; results_view, exportgraphics(gcf, [name, '.png']), liquid_2D_broken_dam_comp, save('s0', 't', 'xs'), clearvars -except id ib iv iw, close all
name = 'liquid_2D_broken_dam_1'; results_view, exportgraphics(gcf, [name, '.png']), liquid_2D_broken_dam_comp, save('s1', 't', 'xs'), clearvars -except id ib iv iw, close all
name = 'liquid_2D_broken_dam_2'; results_view, exportgraphics(gcf, [name, '.png']), liquid_2D_broken_dam_comp, save('s2', 't', 'xs'), clearvars -except id ib iv iw, close all
name = 'liquid_2D_broken_dam_3'; results_view, exportgraphics(gcf, [name, '.png']), liquid_2D_broken_dam_comp, save('s3', 't', 'xs'), clearvars -except id ib iv iw, close all

load liquid_2D_broken_dam_exp
c = {'k-', 'k--', 'k-.', 'k:'};
for j = 0 : 3
    x = []; y = [];
    eval(['load(''s', num2str(j), ''')']);
    for i = 1 : length(xs(:, 1))
        x = [x, max(xs(i, :)) / 0.05715]; %#ok<AGROW>
        y = [y, t(i) * sqrt(9.81 / 0.05715)]; %#ok<AGROW>
    end
    eval(['dam_sim_', num2str(j), ' = [y'', x''];']);  
end

hf = figure; hold on, grid on
plot(dam_exp(:, 1), dam_exp(:, 2), 'k+', 'LineWidth', 2), hold on
for i = 0 : 3
    eval(['plot(dam_sim_', num2str(i), '(:, 1), dam_sim_', num2str(i), '(:, 2), c{i + 1}, ''LineWidth'', 2)'])
end
h = legend('Experiment', '0', '1', '2', '3', 'Location', 'SouthEast');

set(get(hf, 'Children'),'FontSize', 20)
set(h,'FontSize', 18)

axis equal, axis([0 2.5 0.9 3])
xlabel('t(g/a)^{1/2}')
ylabel('z/a')
hold off

exportgraphics(gcf, 'liquid_2D_broken_dam_surge_integration.png')
delete('s0.mat', 's1.mat', 's2.mat', 's3.mat'), close all
