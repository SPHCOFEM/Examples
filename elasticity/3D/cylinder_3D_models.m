clc, clear
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

dim = 3; tmax = 1; a = 1; b = 1; c = 1; sd = 0.05; d = 0.1;

v0x =   0; v0y = 0; v0z =  0.1; r0z =    0.0; name = 'cylinder_3D_tension'; cylinder_3D_grid %#ok<*NASGU> % tension
v0x =   0; v0y = 0; v0z = -0.1; r0z =    0.0; name = 'cylinder_3D_compression'; cylinder_3D_grid % compression
v0x = 0.1; v0y = 0; v0z =    0; r0z =    0.0; name = 'cylinder_3D_shear'; cylinder_3D_grid % shear
v0x =   0; v0y = 0; v0z =    0; r0z = pi / 20; name = 'cylinder_3D_torsion'; cylinder_3D_grid % torsion
