clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

sr = -1000; % dynamic strain rate [1000 / s]
tmax = 4e-4;

% specimen dimensions (m) Casem (2014)
dd = 3.18e-3; expi = 3; name = 'cylinder_SPH_FEM_3D_elastic_dynamic_318'; cylinder_SPH_FEM_3D_symmetry_response %#ok<*NASGU>
dd = 4.76e-3; expi = 2; name = 'cylinder_SPH_FEM_3D_elastic_dynamic_476'; cylinder_SPH_FEM_3D_symmetry_response
dd = 6.35e-3; expi = 1; name = 'cylinder_SPH_FEM_3D_elastic_dynamic_635'; cylinder_SPH_FEM_3D_symmetry_response

% stress versus strain (-, kPa)
% figure('Position', [100, 50, 800, 600])
% e = 0 : 0.05 : 0.4;
% % 25 mm ~ 20 kPa
% S = 20 / 25 * [0, 0,  2,  4,  8, 20,  39,  72, 104; % 6.35 mm, 1000/s
%                0, 0,  4, 11, 25, 47,  66,  88, 116; % 4.76 mm, 1000/s
%                0, 0, 18, 50, 70, 82, 104, 127, 140]; % 3.18 mm, 1000/s
% ei = 0 : 0.01 : 0.4; % strain [-]
% Si = S(expi, :);
% he = plot(e, Si, 'k*'); hold on, grid on
% Si = spline(e, Si, ei); % stress (kPa)
% Sl = -fxc(:, 2) / (pi * rd * rd / 4) / 1000; % transmitter (kPa)
% Su = fxc(:, 1) / (pi * rd * rd / 4) / 1000; % impactor (kPa)
% plot(ei, Si, 'r:');
% hi = plot(c1, Sl, 'LineWidth', 2);
% ht = plot(c1, Su, 'LineWidth', 2);
% xlabel('compressive engineering  strain \epsilon [-]')
% ylabel('compressive engineering stress \sigma [kPa]')
% legend([he, hi, ht], 'experiment', 'transmitter', 'impactor', ...
%                      'Location', 'SouthEast')
% axis([0, 0.4, ylim])
% title(name(end - 2 : end))
% set(gca, 'FontSize', 14)
% exportgraphics(gcf, [name, '_curve.png'])
