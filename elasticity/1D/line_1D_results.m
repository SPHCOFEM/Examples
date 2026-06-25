clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

id = 0; % display only movie
ib = 1; % draw boundary
iw = 1; % make movie
nt = 10; % movie step

iv = [0, 90];
name = 'line_1D_tension'; results_read, line_1D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw nt iv, close all %#ok<*NASGU>
name = 'line_1D_compression'; results_read, line_1D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw nt iv, close all
name = 'line_1D_bending'; results_read, line_1D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw nt iv, close all

name = 'line_2D_tension'; results_read, line_1D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw nt iv, close all %#ok<*NASGU>
name = 'line_2D_compression'; results_read, line_1D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw nt iv, close all
name = 'line_2D_bending'; results_read, line_1D_c2, results_view, exportgraphics(gcf,[name,'.png']), clearvars -except id ib iw nt iv, close all
