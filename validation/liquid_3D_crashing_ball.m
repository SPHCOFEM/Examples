clc, clear
sdx = 0.0075; sdy = sdx; sdz = sdx;

% name
name = 'liquid_3D_crashing_ball';

% dimension
dim = 3;

% termination time
tmax = 0.5;

%     dtsave dtinit dtmax cour kstab
time = [0.02,   0.1,    0, 0.9, 0.9];

%      ax ay az
gacc = [0, 0, 0];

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

%   number domain type  rho     mu      T  kappa gamma c1 c2 c3 c4
mater = [3,     1,   3, 996, 0.001, 2.2e9,     0,    7, 0, 0, 0, 0;
%         4,     1,   3, 996, 0.001,   300,     0,    7, 0, 0, 0, 0;
%   number domain type  rho     mu      T  kappa gamma c1 c2 c3 c4
         1,     1,   4,   1,   0.3,     1, 0.001,    0, 0, 0, 0, 0];

%        number slave master type             ct  klin knon kf kd
%contact = [   1,    1,     2,   1, 0.9 * sdx / 2,    1,   6, 0, 0];
contact = [   1,    3,     1,   1, 0.9 * sdx / 2,    1,   0, 0, 0];

%   number       x     y     z
bnode = [1, -0.105,  0.3,  0.3;
         2, -0.105, -0.3,  0.3;
         3, -0.105, -0.3, -0.3;
         4, -0.105,  0.3, -0.3];
    
%   number mat N1 N2 N3 N4
belem = [1,  1, 3, 1, 4, 4;
         2,  1, 3, 2, 1, 1];
    
%        N  type  x  y  z angx angy angz frame
bounc = [1,    0, 1, 1, 1,   0,   0,   0,    0;
         2,    0, 1, 1, 1,   0,   0,   0,    0;
         3,    0, 1, 1, 1,   0,   0,   0,    0;
         4,    0, 1, 1, 1,   0,   0,   0,    0];

r = 0.1;
snode = [];
invel = [];
count = 4;

for x = -0.1 + sdx : sdx : 0.1 - sdx
   for y = -0.1 + sdy : sdy : 0.1 - sdy
      for z = -0.1 + sdz : sdz : 0.1 - sdz
         if x ^ 2 + y ^ 2 + z ^ 2 < r ^ 2
            count = count + 1;
            snode = [snode; count, ...
                     3, sdx * sdy * sdz, x, y, z]; %#ok<AGROW>
            invel = [invel; count, -1, 0, 0, 0, 0, 0, 0]; %#ok<AGROW>
         end
      end
   end
end

clear count x y z r sdx sdy sdz 
model_save
