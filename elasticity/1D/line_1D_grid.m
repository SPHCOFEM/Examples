%% initialization
%     dtsave dtinit dtmax cour kstab
time = [0.01,   0.1,    0, 0.9,  0.9];

%      ax ay az
gacc = [0, 0, 0];

%    dcheck dprt cprt nnopt opt ccont intscheme memcheck
optim = [ 1,   1,   1,    1,  1,    1,        1,       1];

%   visc alpha beta  eta zeta nas theta xsph xeps
sph = [0,  1.2, 0.0, 0.1, 0.3,  4,  0.0,   0    0];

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

%% material (ballistic gelatine)
E = 73.4e3; % elastic modulus [Pa] Czener (2015)
nu = 0.49; % Poisson's number [-] Czener (2015): ng = 0.5
K = E / 3 / (1 - 2 * nu); % bulk modulus [Pa]
G = E / 2 / (1 + nu); % shear modulus [Pa]
rho = 860; % density [kg/m3] Casem (2014)

%% polycarbonate boundary
% E = 2.2e9; % [Pa] average from https://en.wikipedia.org/wiki/Polycarbonate
% nu = 0.37; % [-] from https://en.wikipedia.org/wiki/Polycarbonate
% rho = 1.21e3; % [kg/m3] average from https://en.wikipedia.org/wiki/Polycarbonate
% K = E / 3 / (1 - 2 * nu); % bulk modulus [Pa]
% G = E / 2 / (1 + nu); % shear modulus [Pa]

%   number domain type  rho   G   K kappa gamma c1 c2 c3 c4
mater = [1,     1,   7, rho,  G,  K,    0,    1, 0, 0, 0, 0;
         2,     1,   7, rho,  G,  K,    0,    1, 0, 0, 0, 0];

%% domain
snode = []; count = 0;
for x = sd / 2 : sd : a - sd / 2
    count = count + 1;
    %         node number mat       vol  x  y  z
    snode = [snode; count,  1, sd ^ dim, x, 0, 0]; %#ok<AGROW>
end

%% boundary
%      node number mat       vol           x  y  z
snode = [snode;
         count + 1,  2, sd ^ dim,   - sd / 2, 0, 0;
         count + 2,  2, sd ^ dim, a + sd / 2, 0, 0];
%            node type bx by bz angx angy angz frame
bounc = [count + 1, -1, 1, 1, 1,   0,   0,   0,    0;
         count + 2, -1, 1, 1, 1,   0,   0,   0,    0];
%           number   vx   vy vz ox oy oz frame
invel = [count + 1,   0,   0, 0, 0, 0, 0,    0;
         count + 2, v0x, v0y, 0, 0, 0, 0,    0];

%% save
model_view
model_save
