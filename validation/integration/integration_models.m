clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

optim = [1, 1, 10, 0,  5, 1, 0, 1]; name = 'liquid_2D_broken_dam_0'; liquid_2D_broken_dam %#ok<*NASGU>
optim = [1, 1, 10, 0,  5, 1, 1, 1]; name = 'liquid_2D_broken_dam_1'; liquid_2D_broken_dam
optim = [1, 1, 10, 0,  5, 1, 2, 1]; name = 'liquid_2D_broken_dam_2'; liquid_2D_broken_dam
optim = [1, 1, 10, 0,  5, 1, 3, 1]; name = 'liquid_2D_broken_dam_3'; liquid_2D_broken_dam
