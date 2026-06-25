clc, clear
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

dim = 2; tmax = 1; a = 1; b = 1; sd = 0.05; d = 0.5;

v0x =   0; v0y =  0.1; name = 'square_2D_tension'; square_2D_grid %#ok<*NASGU> % tension
v0x =   0; v0y = -0.1; name = 'square_2D_compression'; square_2D_grid % compression
v0x = 0.1; v0y =    0; name = 'square_2D_shear'; square_2D_grid % shear
