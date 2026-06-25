clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

id = 0; % display only movie
ib = 1; % draw boundary
iw = 1; % make movie

nt = 1; % state step
iv = [15, 25];
%iv = [15, 0];

name = 'cylinder_3D_tension'; results_read, cylinder_3D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw iv nt, close all %#ok<*NASGU>
name = 'cylinder_3D_compression'; results_read, cylinder_3D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw iv nt, close all
name = 'cylinder_3D_shear'; results_read, cylinder_3D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw iv nt, close all
name = 'cylinder_3D_torsion'; results_read, cylinder_3D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw iv nt, close all
