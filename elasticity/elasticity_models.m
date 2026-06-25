clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

test

cd 1D
clear
dim = 1; tmax = 1; a = 1; sd = 0.05; tmax = 1;
v0x =  0.1; v0y =  0; name = 'line_1D_tension'; line_1D_grid %#ok<*NASGU> % tension
v0x = -0.1; v0y =  0; name = 'line_1D_compression'; line_1D_grid % compression
v0x =  0; v0y = -0.1; name = 'line_1D_bending'; line_1D_grid % compression

clear
dim = 2; tmax = 1; a = 1; sd = 0.05;
v0x =  0.1; v0y =  0; name = 'line_2D_tension'; line_1D_grid %#ok<*NASGU> % tension
v0x = -0.1; v0y =  0; name = 'line_2D_compression'; line_1D_grid % compression
v0x =  0; v0y = -0.1; name = 'line_2D_bending'; line_1D_grid % compression

cd ../2D
clear
dim = 2; tmax = 1; a = 1; b = 1; sd = 0.05; d = 0.5;
v0x =   0; v0y =  0.1; name = 'square_2D_tension'; square_2D_grid %#ok<*NASGU> % tension
v0x =   0; v0y = -0.1; name = 'square_2D_compression'; square_2D_grid % compression
v0x = 0.1; v0y =    0; name = 'square_2D_shear'; square_2D_grid % shear

cd ../3D
clear
dim = 3; tmax = 1; a = 1; b = 1; c = 1; sd = 0.05; d = 0.1;
v0x =   0; v0y = 0; v0z =  0.1; name = 'cube_3D_tension'; cube_3D_grid %#ok<*NASGU> % tension
v0x =   0; v0y = 0; v0z = -0.1; name = 'cube_3D_compression'; cube_3D_grid % compression
v0x = 0.1; v0y = 0; v0z =    0; name = 'cube_3D_shear'; cube_3D_grid % shear
