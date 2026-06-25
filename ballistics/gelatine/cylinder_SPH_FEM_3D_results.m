%sr = 0.01; % quasi-static strain rate [0.01 / s]
%sr = -0.01; % quasi-static strain rate [0.01 / s]
%sr = 1000; % dynamic strain rate [1000 / s]
%sr = -1000; % dynamic strain rate [1000 / s]

dd = 6.35e-3; rd = dd / 2; hd = dd; % specimen dimensions [m] Casem (2014)
vmax = abs(sr) * hd; % velocity related to strain rate [m/s]
tmax = (hd / 2) / vmax; % time for half compression [s]

switch sr
    case 0.01
        name = 'cylinder_SPH_FEM_3D_symmetry_static'; % sr = 0.01, SPH
    case -0.01
        name = 'cylinder_SPH_FEM_3D_elastic_static'; % sr = 0.01, test
        vmax = -vmax; tmax = -tmax;
    case 1000
        name = 'cylinder_SPH_FEM_3D_symmetry_dynamic'; % sr = 1000, MG
    case -1000
        name = 'cylinder_SPH_FEM_3D_elastic_dynamic'; % sr = 1000, test
end

% read results
results_read

% define output
id = 2; % draw composition ([0] only movie, [1] only variable, [2] movie with variable)
nt = 10; % state step for creating movie
ib = 0; % draw boundary elements ([0] nodes, [1] with elements)
iv = [-45, 30]; % draw view [azimuth, elevation]
%iv = [30, 30]; % draw view [azimuth, elevation]
%iv = [0, 90]; % draw view [azimuth, elevation]
iw = 1; % save movie

% abscissa and ordinate
c1val = '\epsilon [-]';
c1 = t / tmax / 2;
c2val = 'p [kPa]';
c2 = ps / 1000;

% view results
results_view
exportgraphics(gcf, [name, '_states.png'])

% stress versus strain [-, kPa]
figure('Position', [100, 50, 800, 600])
%e = 0 : 0.01 : 0.5; % strain [-]
%s = spline(0 : 0.1 : 0.5, [0, 6, 18, 34, 56, 84], e); % stress [kPa]
Su = fxc(:, 1) / (pi * rd * rd / 4) / 1000;
%Su = -fxc(:, 2) / (pi * rd * rd / 4) / 1000;
Sf = pam_CFC(t, Su, 1 / (t(2) - t(1)), 60);
%plot(c1, Su, c1, Sf, 'LineWidth', 2), grid on
%plot(e, s, c1, Su, 'LineWidth', 2), grid on
plot(c1, Su, 'LineWidth', 2), grid on
xlabel('compressive engineering strain \epsilon [-]')
ylabel('compressive engineering stress \sigma [kPa]')
set(gca, 'FontSize', 14)
exportgraphics(gcf, [name, '_curve.png'])
