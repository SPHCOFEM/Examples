%% model
clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

sr = -1000;
dd = 6.35e-3; cylinder_SPH_FEM_3D_symmetry_grid

title('')
text(0, 4e-3,3e-3, 'transmitter')
text(6e-3, 4e-3,3e-3, 'projectile')
exportgraphics(gcf, 'setup.png')

pause

%% movie
ib = 2;
%ib = 1;
id = 0;
iv = [0,0 ];
%iv = [-45, 30];
results_view
colorbar off
title('')
%axis on
text(0, 4e-3,3e-3, 'transmitter')
text(3e-3, 4e-3,3e-3, 'projectile')
exportgraphics(gcf, 'compression.png')

%% force
figure('Position', [100, 50, 800, 600])
ee = 0 : 0.05 : 0.4;
Se = 20 / 25 * [0, 0,  2,  4,  8, 20,  39,  72, 104]; % 6.35 mm, 1000/s
plot(ee, Se, 'k*'); hold on, grid on % stress (kPa)
es = t / tmax / 2;
Ss = -fxc(:, 2) / (pi * rd * rd / 4) / 1000; % transmitter (kPa)
plot(es, Ss, 'LineWidth', 2);
xlabel('\epsilon (-)'), ylabel('\sigma (kPa)')
legend('experiment', 'simulation', 'Location', 'NorthWest')
axis([0, 0.4, 0, 100])
set(gca, 'FontSize', 14)
exportgraphics(gcf, 'comparison.png')
