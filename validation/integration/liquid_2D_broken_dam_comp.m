load liquid_2D_broken_dam_exp
% save liquid_2D_broken_dam_exp dam_exp

x = []; y = [];
for i = 1 : length(xs(:, 1))
    x = [x, max(xs(i, :)) / 0.05715]; %#ok<AGROW>
    y = [y, t(i) * sqrt(9.81 / 0.05715)]; %#ok<AGROW>
end
dam_sim = [y', x'];

hf = figure; hold on, grid on
plot(dam_exp(:, 1), dam_exp(:, 2), 'k+', 'LineWidth', 2)
plot(dam_sim(:, 1), dam_sim(:, 2), 'k-', 'LineWidth', 2)
h = legend('Experiment', 'SPH', 'Location', 'SouthEast');

set(get(hf, 'Children'),'FontSize', 20)
set(h,'FontSize', 18)

axis equal, axis([0 2.5 0.9 3])
xlabel('t(g/a)^{1/2}')
ylabel('z/a')
hold off

exportgraphics(gcf, [name(1 : end - 2), '_surge_', name(end), '.png'])
