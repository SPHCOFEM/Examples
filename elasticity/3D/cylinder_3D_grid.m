%% initialization
%     dtsave dtinit dtmax cour kstab
time = [0.05,   0.1,    0, 0.9,  0.9];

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

%   number domain type   rho  G  K kappa gamma    c1    c2    c3    c4
mater = [1,     1,   7,  rho, G, K,    0,    7,    0,    0,    0,    0;
%   number domain type   rho  G  K     -     -    c1    c2    c3    c4;
         2,     1,   0,  rho, G, K,    0,    7, 9777, 8046, 8047, 8048;
%         3,     1,   0,  rho, G, K,    0,    7, 9778, 9000, 9001, 9002];
         3,     1,   0, -rho, 1, 1,    1,    1, 9778, 9000, 9001, 9002];

%% domain
snode = []; invel = []; count = 0; bounc = []; 
for x = sd / 2 : sd : a - sd / 2
    for y = sd / 2 : sd : b - sd / 2
        for z = sd / 2 : sd : c - sd / 2
            if (x - a / 2) ^ 2 + (y - b / 2) ^ 2 < (a / 2) ^ 2
                count = count + 1;
                %         node number mat       vol  x  y  z
                snode = [snode; count,  1, sd ^ dim, x, y, z]; %#ok<AGROW>
                %         node number vx vy vz ox oy oz frame
                invel = [invel; count, 0, 0, 0, 0, 0, 0,    0]; %#ok<AGROW>
            end
        end
    end
end

%% lower boundary
for x = sd / 2 - d : sd : a - sd / 2 + d
    for y = sd / 2 - d : sd : b - sd / 2 + d
        for z = (-sd / 2 : -sd : -2 * sd - sd / 2)
            count = count + 1;
            %         node number  mat       vol  x  y  z
            snode = [snode; count,   2, sd ^ dim, x, y, z]; %#ok<AGROW>
            %         node number type tx ty tz rx ry rz frame
            bounc = [bounc; count,  -1, 1, 1, 1, 0, 0, 0,    0]; %#ok<AGROW>
            %         node number      vx vy vz ox oy oz frame
            invel = [invel; count,      0, 0, 0, 0, 0, 0,    0]; %#ok<AGROW>
        end
    end
end

%% upper boundary
for x = sd / 2 - d : sd : a - sd / 2 + d
    for y = sd / 2 - d : sd : b - sd / 2 + d
        for z = (b + sd / 2 : sd : c + 2 * sd + sd / 2)
            count = count + 1;
            %         node number mat       vol  x  y  z
            snode = [snode; count,  3, sd ^ dim, x, y, z]; %#ok<AGROW>
            %         node number type tx   ty   tz rx ry rz frame
            bounc = [bounc; count,  -1, 1,   1,   1, 0, 0, 0,    0]; %#ok<AGROW>
            %         node number      vx   vy   vz ox oy oz frame
            invel = [invel; count,    v0x, v0y, v0z, 0, 0, 0,    0]; %#ok<AGROW>
        end
    end
end

%% rigid bodies
%             node number mat       vol    x    y       z
snode = [snode; count + 1,  2, sd ^ dim, 0.5, 0.5, -0.075];
snode = [snode; count + 2,  3, sd ^ dim, 0.5, 0.5,  1.075];
%      node number type  tx   ty   tz rx ry   rz frame
bounc = [count + 1,   0,  1,   1,   1, 1, 1,   1,    0;
         count + 2,  -1,  1,   1,   1, 1, 1,   1,    0];
%      node number       vx   vy   vz ox oy   oz frame
invel = [count + 2,     v0x, v0y, v0z, 0, 0, r0z,    0];

%% save
model_view
model_save
