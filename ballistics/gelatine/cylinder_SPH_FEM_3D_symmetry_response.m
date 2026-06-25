rd = dd / 2; hd = dd; % radius and height (m)
%vmax = abs(sr) * hd; % velocity related to strain rate (m/s)
%tmax = (hd / 2) / vmax; % time for half compression (s)
disp(name)

% read results
results_read

% define output
id = 2; % draw composition ([0] only movie, [1] only variable, [2] movie with variable)
nt = 10; % state step for creating movie
%ib = 1; % draw boundary elements ([0] nodes, [1] with elements)
ib = 2; % draw boundary elements ([0] nodes, [1] with elements, [1] with elements and edges)
%iv = [-45, 30]; % draw view [azimuth, elevation]
iv = [0,0]; % draw view [azimuth, elevation]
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

% stress versus strain (-, kPa)
figure('Position', [100, 50, 800, 600])
e = 0 : 0.05 : 0.4;
% 25 mm ~ 20 kPa
S = 20 / 25 * [0, 0,  2,  4,  8, 20,  39,  72, 104; % 6.35 mm, 1000/s
               0, 0,  4, 11, 25, 47,  66,  88, 116; % 4.76 mm, 1000/s
               0, 0, 18, 50, 70, 82, 104, 127, 140]; % 3.18 mm, 1000/s
ei = 0 : 0.01 : 0.4; % strain (-)
Si = S(expi, :);
he = plot(e, Si, 'k*'); hold on, grid on
Si = spline(e, Si, ei); % stress (kPa)
Sl = -fxc(:, 2) / (pi * rd * rd / 4) / 1000; % transmitter (kPa)
Su = fxc(:, 1) / (pi * rd * rd / 4) / 1000; % impactor (kPa)
%Su = pam_CFC(t, Su, 1 / (t(2) - t(1)), 60);
plot(ei, Si, 'r:');
hi = plot(c1, Sl, 'LineWidth', 2);
ht = plot(c1, Su, 'LineWidth', 2);
xlabel('compressive engineering  strain \epsilon (-)')
ylabel('compressive engineering stress \sigma (kPa)')
legend([he, hi, ht], 'experiment', 'transmitter', 'impactor', ...
                     'Location', 'SouthEast')
axis([0, 0.4, ylim])
title(name(end - 2 : end))
set(gca, 'FontSize', 14)
exportgraphics(gcf, [name, '_curve.png'])
