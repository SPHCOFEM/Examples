clc, clear
x = linspace(-1, 1, 1001); sdx = x(2) - x(1); 

% name
name = 'gas_1D_shock_tube';

% dimension
dim = 1;

% termination time
tmax = 0.230768;

%     dtsave dtinit dtmax cour kstab
time = [0.01,   0.1,    0, 0.9,  0.9];

%      ax ay az
gacc = [0, 0, 0];

%    dcheck dprt cprt nnopt opt ccont intscheme memcheck
optim = [ 1,   1,  10,    0,  5,    1,        1,       1];

%     visc alpha beta  eta zeta nas theta xsph xeps
sph = [  0,    1,   1, 0.1, 0.3,  4, 0.01,   0    0];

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

%   number domain type   rho  mu       T kappa gamma c1 c2 c3 c4
mater = [1,     1,   1,    1,  0, 0.0035,  1.4,  720, 0, 0, 0, 0;
         2,     1,   1, 0.25,  0, 0.0025,  1.4,  720, 0, 0, 0, 0];

snode = [];
inpre = [];
count = 0;
for x = -1 + sdx / 2 : sdx : 1 - sdx / 2
    count = count + 1;
    %         node number       mat  vol  x  y  z
    snode = [snode; count, ...
             (x < 0) + 2 * (x >= 0), sdx, x, 0, 0]; %#ok<AGROW>
    %         node number                          p
    inpre = [inpre; count,(x < 0) + 0.1795 *(x >= 0)]; %#ok<AGROW>
end

clear count x sdx
model_save
