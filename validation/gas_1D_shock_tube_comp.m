figure, hold on, axis([-1, 1, 0, 1.5])
plot([-1, 0], [1, 1], 'k-')
text(-0.6, 1.05, '\rho  =  1', 'FontSize', 20)
plot([0, 1], [0.25, 0.25], 'k-')
text(0.3, 0.3, '\rho  =  0.25', 'FontSize', 20)
xlabel('x [m]', 'FontSize', 20)
ylabel('\rho [kgm^{-3}]', 'FontSize', 20)
set(gca, 'FontSize', 20)
exportgraphics(gcf, [name, '_setup_density.png'])

figure, hold on, axis([-1, 1, 0, 1.5])
plot([-1, 0], [1, 1], 'k-')
text(-0.6, 1.05, 'p  =  1', 'FontSize', 20)
plot([0, 1], [0.1795, 0.1795], 'k-')
text(0.3, 0.2295, 'p  =  0.1795', 'FontSize', 20)
xlabel('x [m]', 'FontSize', 20)
ylabel('p [Pa]', 'FontSize', 20)
set(gca, 'FontSize', 20)
exportgraphics(gcf, [name, '_setup_pressure.png'])

setax = [-0.5, 0.5, 0, 1.2];
[m, n] = size(xs);

pxex = [0, 17, 41, 86, 86, 100] / 100 - 0.5;
pyex = [1, 1, 0.43, 0.43, 0.18, 0.18];

figure, hold on, axis(setax)
plot(pxex, pyex, 'k-', 'LineWidth', 2)
plot(xs(m, :), ps(m, :), 'ko')
xlabel('x [m]', 'FontSize', 20)
ylabel('p [Pa]', 'FontSize', 20)
legend('Exp', 'SPH')
set(gca, 'FontSize', 20)
grid
exportgraphics(gcf, [name, '_comp_pressure.png'])

rxex = [0, 17, 41, 64, 64, 86, 86, 100]/100-0.5;
ryex = [1, 1, 0.58, 0.58, 0.48, 0.48, 0.25, 0.25];

figure, hold on, axis(setax)
plot(rxex, ryex, 'k-', 'LineWidth', 2)
plot(xs(m, :), rhos(m, :), 'ko')
xlabel('x [m]', 'FontSize', 20)
ylabel('\rho [kgm^{-3}]', 'FontSize', 20)
legend('Experiment', 'SPHCOFEM')
set(gca, 'FontSize', 20)
grid
exportgraphics(gcf, [name, '_comp_density.png'])
