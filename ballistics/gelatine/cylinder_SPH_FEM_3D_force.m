%% static
% figure, image(imread('cylinder_compression_experiment_static.png'))
% set(gca, 'XTickLabel', round(100 * linspace(0.5 / 9, 0.5, 9)) / 100)
% set(gca, 'YTickLabel', round(linspace(100 - 100 / 8, 0, 8))), grid on
% G = ginput;
%ee = 0 : 100 : 900;
%Fe = (800.0475 - [800.0475, 789.1878, 747.5588, 691.4502, 622.6719, 546.6538, 455.2511, 357.5136, 246.2014, 112.2647]) * 100 / 800;
%figure('Position', [50, 500, 600, 400]), plot(ee, Fe, 'r+', 'LineWidth', 3), hold on, grid on, legend('Casem et al., 2014')
%xlabel('\epsilon (-)'), ylabel('\sigma (kPa)'), set(gca, 'FontSize', 16)

%% dynamic
% figure, image(imread('cylinder_compression_experiment_dynamic.png'))
% set(gca, 'XTickLabel', round(100 * linspace(0.4 / 9, 0.4, 9)) / 100)
% set(gca, 'YTickLabel', round(linspace(140 - 140 / 8, 0, 8))), grid on
% G = ginput;
%ee = 0 : 100 : 900;
%Fe = (798.2376 - [798.2376, 794.6176, 786.4729, 771.9932, 723.1244, 647.1063, 567.4683, 484.2104, 399.1425, 276.9706]) * 140 / 800;
%figure('Position', [750, 500, 600, 400]), plot(ee, Fe, 'r+', 'LineWidth', 3), hold on, grid on, hold on, grid on, legend('Casem et al., 2014')
%xlabel('\epsilon (-)'), ylabel('\sigma (kPa)'), set(gca, 'FontSize', 16)
