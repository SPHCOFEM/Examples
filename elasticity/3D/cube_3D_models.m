clc, clear
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

dim = 3; tmax = 1; a = 1; b = 1; c = 1; sd = 0.05; d = 0.1;

v0x =   0; v0y = 0; v0z =  0.1; name = 'cube_3D_tension'; cube_3D_grid %#ok<*NASGU> % tension
v0x =   0; v0y = 0; v0z = -0.1; name = 'cube_3D_compression'; cube_3D_grid % compression
v0x = 0.1; v0y = 0; v0z =    0; name = 'cube_3D_shear'; cube_3D_grid % shear
