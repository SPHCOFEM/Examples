clc, clear
sdx = 5e-4; sdy = sdx;

% name
name = 'liquid_2D_curved_tube';

% dimension
dim = 2;

% termination time
tmax = 0.1;

%      dtsave dtinit dtmax cour kstab
time = [0.005,   0.1,    0, 0.9,  0.9];

%      ax     ay az
gacc = [0, -9.81, 0];

%    dcheck dprt cprt nnopt opt ccont intscheme memcheck
optim = [ 1,   1,  10,    0,  5,    1,        1,       1];

%     visc alpha beta  eta zeta nas theta xsph xeps
sph = [  0,  1.2, 1.5, 0.1, 0.3,  4, 0.01,   0    0];

%       c0    c1
fem = [5e3, 1e-5];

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

%   number domain type  rho     mu    T  kappa gamma c1 c2 c3 c4
mater = [1,     1,   3, 996, 0.001, 300,     0,    7, 0, 0, 0, 0;
         2,     1,   4, 3e3,   0.4, 1e6, 0.001,    0, 0, 0, 0, 0];

%     number slave master type             ct  klin knon kf kd
contact = [1,    1,     2,   1, 0.9 * sdx / 2,  100,   0, 0, 0];

%    number        x        y  z
bnode = [ 1,       0, -0.0260, 0;
          2,  0.0077, -0.0236, 0;
          3,  0.0139, -0.0191, 0;
          4,  0.0181, -0.0132, 0;
          5,  0.0202, -0.0066, 0;
          6,  0.0200,       0, 0;
          7,  0.0000, -0.0300, 0;
          8,  0.0093, -0.0285, 0;
          9,  0.0176, -0.0243, 0;
         10,  0.0243, -0.0176, 0;
         11,  0.0285, -0.0093, 0;
         12,  0.0300,       0, 0;
         13,  0.0200,  0.0300, 0;
         14,  0.0300,  0.0300, 0;
         15, -0.0300, -0.0260, 0;
         16, -0.0300, -0.0300, 0];

%   element mat  N1  N2  N3  N4
belem = [ 1,  2,  1,  2,  2,  2;
          2,  2,  2,  3,  3,  3;
          3,  2,  3,  4,  4,  4;
          4,  2,  4,  5,  5,  5;
          5,  2,  5,  6,  6,  6;
          6,  2, 12, 11, 11, 11;
          7,  2, 11, 10, 10, 10;
          8,  2, 10,  9,  9,  9;
          9,  2,  9,  8,  8,  8;
         10,  2,  8,  7,  7,  7;
         11,  2, 14, 12, 12, 12;
         12,  2,  6, 13, 13, 13;
         13,  2, 15,  1,  1,  1;
         14,  2,  7, 16, 16, 16];

%    number type  x  y  z angx angy angz frame
bounc = [13,   0, 1, 1, 1,   0,   0,   0,    0; 
         14,   0, 1, 1, 1,   0,   0,   0,    0;
         15,   0, 1, 1, 1,   0,   0,   0,    0;
         16,   0, 1, 1, 1,   0,   0,   0,    0];

snode = [];
invel = [];
count = 16;
for x = 0.02 + sdx / 2 : sdx : 0.03 - sdx/2
    for y = sdy / 2 : sdy : 0.06 - sdy / 2
        count = count+1;
        %         node number mat        vol  x  y  z
        snode = [snode; count,  1, sdx * sdy, x, y, 0]; %#ok<AGROW>
        %         node number vx  vy vz ox oy oz frame
        invel = [invel; count, 0, -1, 0, 0, 0, 0,    0]; %#ok<AGROW>
   end
end

clear count x y sdx sdy
model_save
