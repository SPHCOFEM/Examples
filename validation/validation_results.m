clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

id = 0; % display only movie
ib = 1; % draw boundary
iv = [0, 90]; % view angle
iw = 1; % make movie

name = 'gas_1D_shock_tube'; results_view, exportgraphics(gcf,[name,'.png']), gas_1D_shock_tube_comp, clearvars -except id ib iv iw, close all
name = 'liquid_2D_broken_dam'; results_view, exportgraphics(gcf, [name, '.png']), liquid_2D_broken_dam_comp, clearvars -except id ib iv iw, close all
name = 'liquid_2D_curved_tube'; results_view, exportgraphics(gcf, [name, '.png']), clearvars -except id ib iv iw, close all
name = 'liquid_3D_crashing_ball'; results_view, exportgraphics(gcf, [name, '.png']), clearvars -except id ib iv iw, close all
