%% TPE (thermoplastic elastomer) gel
% triblock copolymer poly(styrene-b-ethylene-co-butylene-b-styrene) (SEBS)
% styrene content is 33 % (Kraton Polymers, Houston, TX)
% It is swollen with mineral oil, a mid-block selective solvent. 
% The mineral oil and SEBS were measured at
% a ratio of 20 % polymer to 80 % solvent by volume.

%% cylinder sample (Casem, 2014)
% specimen diameter (m) and compressive engineering stress (kPa)
%dd = 3.18e-3; % Sigma = 95e3;
%dd = 4.76e-3; % Sigma = 92e3;
%dd = 6.35e-3; % Sigma = 85e3;
rd = dd / 2; hd = dd; % radius and height

%Sigma = 95e3; % average static compressive engineering stress (kPa)
%epsilon = 0.5; % static compressive engineering strain (-)
Sigma = 70e3; % average static compressive engineering stress (kPa)
epsilon = 0.3; % dynamic compressive engineering strain (-)

%% sound speed
% c = sqrt(K / rho) % for liquid
% c = sqrt(E / rho) % for solid
% viscosity nu = nu(v,T)
% dynamic viscosity (eta) = rho * kinematic viscosity (nu)
% volumetric internal energy (u = cV * T)
% add deviatoric term to EOM

%% gelatine cylinder (domain)
%Eg = 1.8e9; % Casem (2014)
%Eg = 2.5e6; % Awoukeng-Goumtcha (2014)
%Eg = 1.75*109258.875; % https://www.mayfieldha.com/stephen/kevlar-and-blunt-trauma/determining-youngs-modulus.html
%Eg = 73.4e3; % elastic modulus (Pa) Czener (2015)
Eg = Sigma / epsilon; % Casem (2014, Fig. 1)
ng = 0.49; % Poisson's number (-) Czener (2015): ng = 0.5
Kg = Eg / 3 / (1 - 2 * ng); % bulk modulus (Pa)
Gg = Eg / 2 / (1 + ng); % shear modulus (Pa)
%rg = 1060; % density (kg/m^3) Awoukeng-Goumtcha (2014)
rg = 860; % density (kg/m^3) Casem (2014)

%% polycarbonate boundary
Ep = 2.2e9; % (Pa) average from https://en.wikipedia.org/wiki/Polycarbonate
np = 0.37; % (-) from https://en.wikipedia.org/wiki/Polycarbonate
rp = 1.21e3; % (kg/m^3) average from https://en.wikipedia.org/wiki/Polycarbonate
tb = 0.0001; % contact plate thickness (m)

% Kolsky bar 
db = 9.51e-3; rb = db / 2; % diamater (m)
lb = 1.1; % l2 = 0.2; % length (m)
Sb = pi * rb * rb; % cross sectional area (m^2)
mb = Sb * lb * rp; % mass (kg)

%% initialization (kg, m, s)
dim = 3; % 3D
cp = 10; % cycle print interval
sd = dd / 25; % particle distance
iq = 1; % [1] = quarter, [0] = full

%% initial values
cs = 10 * abs(sr) * hd; % initial sound speed = 10 * vmax
hs = 1.4 * sd; % initial smoothing length

%% strain rate
% static:  d = 6.35e-3 mm at strain rate 0.01 / s
% dynamic: d = 6.35e-3 mm at strain rate 1000 / s
% test: d = [6.35e-3, 4.76e-3, 3.18e-3] mm 
%       at strain rate [0.001, 0.01, 0.1, 100, 1000] / s
% strain = dl / l => strain rate = 1000 / s => v = 1000 * hd / 1 s
% strain = 50 % => t = (hd / 2) / v;

%% velocity and time
vmax = abs(sr) * hd; % velocity related to strain rate (m/s)
%tmax = (hd / 2) / vmax; % time for half compression (s)
tmax = 4e-4;
dtsave = tmax / 100; % state save interval

%% functions
funct = [1,      3;  % num pairs
         1,     -1;  % mx my
         0,      0;  % dx dy
         0,      0;  % x1 y1
  tmax / 2, hd / 4;  % x2 y2
      tmax, hd / 2;  % x3 y3
         2,      2;  % num pairs
         1,      1;  % mx my
         0,      0;  % dx dy
         0,      0;  % x1 y1
      tmax,      0]; % x2 y2

%% strain rate loading
switch sr
    case 0.01 % SPH
        %
        % artificial viscosity does not reflect mu
        % -> mg not taken into account in 3 and 23
        % -> viscosity model must be present
        % -> but: visc > 0 => instability
        %
        % alpha corresponds to Newtonean viscosity in artificial viscosity
        % -> alpha may reflect mu
        % -> high alpha violates incompressibility
        %
        name = 'cylinder_SPH_FEM_3D_symmetry_static';
        Ep = Ep / 1e9; % fictional decrease to increase time step
        mg = 40e-3; % Subash (2012) ~ Veysset (2020)
        mg = mg / rg; % dynamic -> kinematic viscosity
        visc = 0; % no viscosity model
        %visc = 3; % viscosity model (Morris, 1997)
        %alpha = 2 * mg * (dim + 2) / (hs * cs) / rg; % Souto (2021)
        alpha = 1.2; beta = 1.5; % artificial viscosity coefficients
        zeta = 0.0; nas = 0; % artificial stress coefficients
        mater = [1, 1, 3, rg, mg, Kg, 0, 7, 1.87, 0.17, 0, 0]; % num domain type rho mu K kappa gamma s G0 c3 c4
    case -0.01 % SPS
        name = ['cylinder_SPH_FEM_3D_elastic_static', '_', num2str(round(100 * vmax))];
        %Ep = Ep / 1e9; % fictional decrease to increase time step
        visc = 0; % no viscosity model
        alpha = 1.2; beta = 0; % artificial viscosity coefficients
        zeta = 0.0; nas = 0; % artificial stress coefficients
        mater = [1, 1, 7, rg, Gg, Kg, 0, 7, 1.87, 0.17, 0, 0]; % num domain type rho mu K kappa gamma s G0 c3 c4
    case 1000 % fluid Mue-Grueneisen for SPH (here mu represent G -> mu is too low)
        name = 'cylinder_SPH_FEM_3D_symmetry_dynamic';
        Ep = Ep / 1e3; % fictional decrease to increase time step
        mg = 40; % Subash (2012)
        mg = mg / rg; % kinematic viscosity
        visc = 0; % no viscosity model
        alpha = 1.2; beta = 1.5; % artificial viscosity coefficients
        zeta = 0.0; nas = 0; % artificial stress coefficients
        mater = [1, 1, 23, rg, mg, Kg, 1520, 0, 1.87, 0.17, 0, 0]; % num domain type rho mu K kappa gamma s G0 c3 c4
    case -1000 % fluid Mue-Grueneisen for SPS
        name = ['cylinder_SPH_FEM_3D_elastic_dynamic', '_', num2str(round(100 * vmax))];
        %Ep = Ep / 1e3; % fictional decrease to increase time step
        visc = 0; % no viscosity model
        %alpha = 10; beta = 0.1; % artificial viscosity coefficients
        alpha = 1.2; beta = 0.0; % artificial viscosity coefficients
        zeta = 0.0; nas = 0; % artificial stress coefficients
        mater = [1, 1, 27, rg, Gg, Kg, 1520, 7, 1.87, 0.17, 0, 0]; % num domain type rho mu K kappa gamma s G0 c3 c4
end

%       dtsave dtinit dtmax cour kstab
time = [dtsave,   0.1,    0, 0.9,  0.9];

%      ax ay az
gacc = [0, 0, 0];

%    dcheck dprt cprt nnopt opt ccont intscheme memcheck
optim = [ 1,   1,  cp,    1,  0,    1,        1,       1];

%% SPH coefficients
%        visc  alpha  beta  eta  zeta  nas theta xsph xeps
sph =   [visc, alpha, beta, 0.1, zeta, nas, 0.01,   0,   0];

%% material
mater = [mater;
%     number domain type rho  nu   E   t  damp c1 c2 c3 c4
           2,     1,   4, rp, np, Ep, tb,    0, 0, 0, 0, 0;  % moving rigid body (impactor)
           3,     1,   4, rp, np, Ep, tb,    0, 0, 0, 0, 0]; % rigid fixed body (base)

%% contact
% Fs = klin * dh
%  dh = as * dt ^ 2 / 2
%  as = Fs / ms
%  => Fs = klin * Fs / ms * dt ^ 2 / 2
%     klin = 2 * ms / dt ^ 2
% ms = rg * sd ^ 3
% dt = hs / cs
%  => klin = 2 * rg * sd ^ 3 * cs ^ 2 / hs ^ 2
ct = 0.9 * sd / 2; % contact thickness
kf = 0; kd = 0; % contact friction and damping

% stiffness parameters
%%if dd == 3.18e-3, klin = 0.001; knon = 0; % 3.18
%if dd == 3.18e-3, klin = 0.0003; knon = 1e-3; % 3.18
if dd == 3.18e-3, klin = 0.0004; knon = 1e-3; % 3.18
elseif dd == 4.76e-3, klin = 0.001; knon = 1e-3; % 4.76
elseif dd == 6.35e-3, klin = 0.003; knon = 1e-3; % 6.35
else % generic parameters
    klin = 2 * rg * sd ^ 3 * cs .^ 2 / hs ^ 2; % contact stiffness
    klin = 0.000023 * klin; % contact stiffness multiplier
end

%          number slave master type  ct  klin  knon  kf  kd
contact = [     1,    1,     2,   1, ct, klin, knon, kf, kd;  % impactor
                2,    1,     3,   1, ct, klin, knon, kf, kd]; % base

%% saved variables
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

%% cylinder geometry
count = 0; snode = []; bounc = [];

% boundary lines
lb1 = []; lb2 = [];
lm1 = []; lm2 = []; lm3 = [];
lt1 = []; lt2 = [];
lr1 = []; lr2 = []; lre1 = []; lre2 = [];

% domain
height = sd / 2 : sd : hd - sd / 2;
width = sd / 2 : sd : rd - sd / 2;
for k = height % z in [sd / 2, h - sd / s]
    for j = width % y in [sd / 2, r - sd / s]
        depth = sd / 2 : sd : sqrt(rd * rd - j * j);
        for i = depth % x
            count = count + 1;
            snode = [snode; count, 1, sd * sd * sd, i, j, k]; %#ok<AGROW>
            %if i == sd / 2 && j == sd / 2 && abs(k - h / 2) < 2.5e-4
            %    disp(['Sensor = ', num2str(count)])
            %end
            if i == sd / 2 && j == sd / 2
                bounc = [bounc; count, 0, 1, 1, 0, 0, 0, 0, 0]; %#ok<AGROW>
            elseif i == sd / 2
                bounc = [bounc; count, 0, 1, 0, 0, 0, 0, 0, 0]; %#ok<AGROW>
            elseif j == sd / 2
                bounc = [bounc; count, 0, 0, 1, 0, 0, 0, 0, 0]; %#ok<AGROW>
            end
            % bottom boundary lines
            if i == depth(1) && k == height(1) % lb1
                lb1 = [lb1, count]; %#ok<AGROW>
            end
            if j == width(1) && k == height(1) % lb2
                lb2 = [lb2, count]; %#ok<AGROW>
            end
            % vertical boundary lines
            if i == depth(1) && j == width(1) % lm1
                lm1 = [lm1, count]; %#ok<AGROW>
            end
            if i == depth(1) && j == width(end) % lm2
                lm2 = [lm2, count]; %#ok<AGROW>
            end
            if i == depth(end) && j == width(1) % lm3
                lm3 = [lm3, count]; %#ok<AGROW>
            end
            % top boundary lines
            if i == depth(1) && k == height(end) % lt1
                lt1 = [lt1, count]; %#ok<AGROW>
            end
            if j == width(1) && k == height(end) % lt2
                lt2 = [lt2, count]; %#ok<AGROW>
            end
            % circular boundary lines
            if i == depth(end) && k == height(1) % lr1
                lr1 = [lr1, count]; %#ok<AGROW>
            end
            if j == width(end) && k == height(1) % lr1
                lre1 = [lre1, count]; %#ok<AGROW>
            end
            if i == depth(end) && k == height(end) % lr2
                lr2 = [lr2, count]; %#ok<AGROW>
            end
            if j == width(end) && k == height(end) % lr2
                lre2 = [lre2, count]; %#ok<AGROW>
            end
        end
    end
end

lr1 = [lr1, lre1(end : -1 : 1)];
lr2 = [lr2, lre2(end : -1 : 1)];

%% quarter -> full
if ~iq % add symmetries xz and yz to full cylinder
    snode = [snode; % xz symmetry
             snode(:, 1) + count, snode(:, 2), snode(:, 3), ...
             snode(:, 4), -snode(:, 5), snode(:, 6)];
    snode = [ snode; % yz symmetry
              snode(:, 1) + 2 * count, snode(:, 2), snode(:, 3), ...
             -snode(:, 4), snode(:, 5), snode(:, 6)];
    bounc = []; % free sides
end

%% pressing plate
if iq == 1 % only quarter
    %           number   x   y   z
    bnode = [count + 1,  0,  0, hd;
             count + 2, rb,  0, hd;
             count + 3, rb, rb, hd;
             count + 4,  0, rb, hd;
             count + 5,  0,  0,  0;
             count + 6, rb,  0,  0;
             count + 7, rb, rb,  0;
             count + 8,  0, rb,  0];
else % full cylinder
    %               number    x    y   z
    bnode = [4 * count + 1, -rb, -rb, hd;
             4 * count + 2,  rb, -rb, hd;
             4 * count + 3,  rb,  rb, hd;
             4 * count + 4, -rb,  rb, hd;
             4 * count + 5, -rb, -rb,  0;
             4 * count + 6,  rb, -rb,  0;
             4 * count + 7,  rb,  rb,  0;
             4 * count + 8, -rb,  rb,  0];
end

%        number mat           n1           n2           n3           n4
belem = [     1,  2, bnode(1, 1), bnode(4, 1), bnode(2, 1), bnode(2, 1);  % impactor
              2,  2, bnode(2, 1), bnode(4, 1), bnode(3, 1), bnode(3, 1);  % impactor
              3,  3, bnode(6, 1), bnode(7, 1), bnode(8, 1), bnode(8, 1);  % base
              4,  3, bnode(8, 1), bnode(5, 1), bnode(6, 1), bnode(6, 1)]; % base

%             number vx vy     vz ox oy oz frame
invel = [bnode(1, 1), 0, 0, -vmax, 0, 0, 0,    0;
         bnode(2, 1), 0, 0, -vmax, 0, 0, 0,    0;
         bnode(3, 1), 0, 0, -vmax, 0, 0, 0,    0;
         bnode(4, 1), 0, 0, -vmax, 0, 0, 0,    0];

%% boundary conditions
if iq == 1 % only quarter
    bounc = [bounc;
             count + 1, 1, 2, 2, 1, 0, 0, 0, 0;
             count + 2, 1, 2, 2, 1, 0, 0, 0, 0;
             count + 3, 1, 2, 2, 1, 0, 0, 0, 0;
             count + 4, 1, 2, 2, 1, 0, 0, 0, 0;
             count + 5, 0, 1, 1, 1, 0, 0, 0, 0;
             count + 6, 0, 1, 1, 1, 0, 0, 0, 0;
             count + 7, 0, 1, 1, 1, 0, 0, 0, 0;
             count + 8, 0, 1, 1, 1, 0, 0, 0, 0];
else % full cylinder
    bounc = [bounc;
             4 * count + 1, 1, 2, 2, 1, 0, 0, 0, 0;
             4 * count + 2, 1, 2, 2, 1, 0, 0, 0, 0;
             4 * count + 3, 1, 2, 2, 1, 0, 0, 0, 0;
             4 * count + 4, 1, 2, 2, 1, 0, 0, 0, 0;
             4 * count + 5, 0, 1, 1, 1, 0, 0, 0, 0;
             4 * count + 6, 0, 1, 1, 1, 0, 0, 0, 0;
             4 * count + 7, 0, 1, 1, 1, 0, 0, 0, 0;
             4 * count + 8, 0, 1, 1, 1, 0, 0, 0, 0];
end

%% [x, y, z] -> [z, y, x]
snode = snode(:, [1, 2, 3, 6, 5, 4]);
bnode = bnode(:, [1, 4, 3, 2]);
bounc = bounc(:, [1, 2, 5, 4, 3, 6, 7, 8, 9]);
% test for boundary condition -1 (keeping initial velocity)
% bounc(end - 7 : end, 2) = -1; % keeps invel
invel(:, 2) = invel(:, 4);
invel(:, 4) = 0;
% clear invel

%% free basins
%bounc(end - 3 : end, 2) = 0; % free basin
%bounc(end - 7 : end - 4, 2) = 0; % free basin

%% display and save
model_view
model_save

% for i = 1 : length(bnode)
%     text(bnode(i, 2), bnode(i, 3), bnode(i, 4), num2str(bnode(i, 1)))
% end
