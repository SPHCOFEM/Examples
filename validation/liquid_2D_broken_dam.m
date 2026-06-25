clc, clear
sdx = 0.001; sdy = 0.001; 

% name
name = 'liquid_2D_broken_dam';

% dimension
dim = 2;

% termination time
tmax = 0.2;

%     dtsave dtinit dtmax cour kstab
time = [0.01,   0.1,    0, 0.9,  0.9];

%      ax     ay az
gacc = [0, -9.81, 0];

%    dcheck dprt cprt nnopt opt ccont intscheme memcheck
optim = [ 1,   1,  10,    0,  5,    1,        1,       1];

%     visc alpha beta  eta zeta nas theta xsph xeps
sph = [  0,  1.2, 1.5, 0.1, 0.3,  4, 0.01,   0    0];

%     c0 c1
fem = [0, 0];

%       dt  kines  innes potes kineb disib defob poteb tote  
%       vs    dvs     as    fs  rhos drhos    us   dus   ps
%       cs     hs     es   des    Os    Ds   dDs
%       vb     ab     fb    xr  psir    vr    or   
%       ar alphar     fr    Mr    Fc
saver = [1,     1,     1,    1,    1,    1,    1,    1,   1, ...
         1,     1,     1,    1,    1,    1,    1,    1,   1, ...
         1,     1,     1,    1,    1,    1,    1, ...
         1,     1,     1,    1,    1,    1,    1, ...
         1,     1,     1,    1,    1];

% stress moduli
% K = E / 3 / (1 - 2 * nu) | E = 9 * K * G / (3 * K + G)
% G = E / 2 / (1 + nu)     | nu = (3 * K - 2 * G) / 2 / (3 * K + G)

% water
%K = 2.2e9; % [Pa]
%nu = 0.49; % [-]
%E = 3 * K * (1 - 2 * nu);
%G = E / 2 / (1 + nu);

%   number domain type  rho     mu    T  kappa gamma c1 c2 c3 c4
mater = [1,     1,   3, 996, 0.001, 300,     0,    7, 0, 0, 0, 0;
%   number domain type  rho     nu    E      t  damp c1 c2 c3 c4
         2,     1,   4,   1,   0.3,   1, 0.001,    0, 0, 0, 0, 0];

%     number slave master type             ct  klin knon kf kd
contact = [1,    1,     2,   1, 0.9 * sdx / 2,    1,   6, 0, 0];

%   number     x     y  z
bnode = [1,    0, 0.06, 0
         2,    0,    0, 0
         3, 0.22,    0, 0];
%         3, 0.2,    0, 0];

%   number mat N1 N2 N3 N4
belem = [1,  2, 3, 2, 2, 2
         2,  2, 2, 1, 1, 1];

%        N type  x  y  z angx angy angz frame
bounc = [1,   0, 1, 1, 1,   0,   0,   0,    0
         2,   0, 1, 1, 1,   0,   0,   0,    0
         3,   0, 1, 1, 1,   0,   0,   0,    0];

snode = []; count = 3;
for x = sdx / 2 : sdx : 0.05715 - sdx / 2
    for y = sdy / 2 : sdy : 0.05715 - sdy / 2
        count = count + 1;
        %         node number mat        vol  x  y  z
        snode = [snode; count,  1, sdx * sdy, x, y, 0]; %#ok<AGROW>
    end
end

clear count x y sdx sdy
model_save
