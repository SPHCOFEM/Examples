clear, clc
addpath('c:\Users\hyncik\Work\HBM\SPHCOFEM\viewer')

id = 0; % display only movie
ib = 1; % draw boundary
iw = 1; % make movie
iv = [-60, 45];
name = 'test_shear';

results_read

% abscissa and ordinate
exx = es(:, 1 : n_s); Sxx = Ss(:, 1 : n_s);
exy = es(:, n_s + 1 : 2 * n_s); Sxy = Ss(:, n_s + 1 : 2 * n_s);
exz = es(:, 2 * n_s + 1 : 3 * n_s); Sxz = Ss(:, 2 * n_s + 1 : 3 * n_s);
eyy = es(:, 3 * n_s + 1 : 4 * n_s); Syy = Ss(:, 3 * n_s + 1 : 4 * n_s);
eyz = es(:, 4 * n_s + 1 : 5 * n_s); Syz = Ss(:, 4 * n_s + 1 : 5 * n_s);
ezz = es(:, 5 * n_s + 1 : 6 * n_s); Szz = Ss(:, 5 * n_s + 1 : 6 * n_s);

c2 = ezz;
c2val = 'e_{zz} [-]';

results_view
close all
