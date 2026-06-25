clc, clear
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

dim = 1; tmax = 1; a = 1; sd = 0.05; tmax = 1;

v0x =  0.1; v0y =  0; name = 'line_1D_tension'; line_1D_grid %#ok<*NASGU> % tension
v0x = -0.1; v0y =  0; name = 'line_1D_compression'; line_1D_grid % compression
v0x =  0; v0y = -0.1; name = 'line_1D_bending'; line_1D_grid % compression

dim = 2; a = 1; sd = 0.05;

v0x =  0.1; v0y =  0; name = 'line_2D_tension'; line_1D_grid %#ok<*NASGU> % tension
v0x = -0.1; v0y =  0; name = 'line_2D_compression'; line_1D_grid % compression
v0x =  0; v0y = -0.1; name = 'line_2D_bending'; line_1D_grid % compression
