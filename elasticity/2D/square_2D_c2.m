% abscissa and ordinate
exx = es(:, 1 : n_s); Sxx = Ss(:, 1 : n_s);
exy = es(:, n_s + 1 : 2 * n_s); Sxy = Ss(:, n_s + 1 : 2 * n_s);
eyy = es(:, 2 * n_s + 1 : 3 * n_s); Sxz = Ss(:, 2 * n_s + 1 : 3 * n_s);

c2 = eyy;
c2val = 'e_{yy} [-]';
