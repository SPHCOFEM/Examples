clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

sph = [0, 1.2, 1.5, 0.1, 0.3, 4, 0.01, 0,   0]; name = 'liquid_2D_broken_dam_0'; liquid_2D_broken_dam %#ok<*NASGU>
sph = [0, 1.2, 1.5, 0.1, 0.3, 4, 0.01, 1, 0.1]; name = 'liquid_2D_broken_dam_1'; liquid_2D_broken_dam
sph = [0, 1.2, 1.5, 0.1, 0.3, 4, 0.01, 2, 0.1]; name = 'liquid_2D_broken_dam_2'; liquid_2D_broken_dam
sph = [0, 1.2, 1.5, 0.1, 0.3, 4, 0.01, 3, 0.1]; name = 'liquid_2D_broken_dam_3'; liquid_2D_broken_dam
