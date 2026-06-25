% abscissa and ordinate
exx = es(:, 1 : n_s); Sxx = Ss(:, 1 : n_s);
exy = es(:, n_s + 1 : 2 * n_s); Sxy = Ss(:, n_s + 1 : 2 * n_s);
exz = es(:, 2 * n_s + 1 : 3 * n_s); Sxz = Ss(:, 2 * n_s + 1 : 3 * n_s);
eyy = es(:, 3 * n_s + 1 : 4 * n_s); Syy = Ss(:, 3 * n_s + 1 : 4 * n_s);
eyz = es(:, 4 * n_s + 1 : 5 * n_s); Syz = Ss(:, 4 * n_s + 1 : 5 * n_s);
ezz = es(:, 5 * n_s + 1 : 6 * n_s); Szz = Ss(:, 5 * n_s + 1 : 6 * n_s);

%c2 = xs;
%c2val = 'x [mm]';

c2 = ezz;
c2val = 'e_{zz} [-]';
%c2 = Syy;
%c2val = 'S_{yy} [-]';
%c2 = ps;
%c2val = 'p [Pa]';

%c2 = ezz;
%c2val = 'e_{zz} [-]';
