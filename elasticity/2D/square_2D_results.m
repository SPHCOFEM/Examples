clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

id = 0; % display only movie
ib = 1; % draw boundary
iw = 1; % make movie

iv = [0, 90];
name = 'square_2D_tension'; results_read, square_2D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw iv, close all %#ok<*NASGU>
name = 'square_2D_compression'; results_read, square_2D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw iv, close all
name = 'square_2D_shear'; results_read, square_2D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw iv, close all
