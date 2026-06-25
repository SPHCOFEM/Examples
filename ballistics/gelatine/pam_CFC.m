function y = pam_CFC(varargin)

% Y = CFC(T,X,S,CFC) filters the input function X(T) obtained
%   with the sampling rate S by the CFC frequency using 4 channels. 
%   The input is required in the SI unit system. The CFC filter works
%   according to the legislation SAE J211.
%
%   Y = CFC(T,X,S,CFC,REG) filters the input function X(T) obtained
%   with the sampling rate S by the CFC frequency using 4 channels
%   according to the regulation RUL ('SAE' or 'ISO'). The regulation 'SAE'
%   concenrs the SAE J211 regulation whilst the regulation 'ISO' concerns
%   the ISO 6487 regulation.
%
%   Y = CFC(T,X,S,CFC,REG,CH) filters the input function X(T) obtained
%   with the sampling rate S by the CFC frequency using the CH channels
%   for any CH equal to 2 or 4 according to the regulation REG.

t = varargin{1};
x = varargin{2};
s = varargin{3};
c = varargin{4};

if nargin > 4
    switch varargin{5}
        case 'SAE'
            rul = 1;
        case 'ISO'
            rul = 0;
    end
else
    rul = 1;
end

if nargin > 5
    ch = varargin{6};
    if ch ~=2 && ch ~= 4
        ch = 4;
    end
else
    ch = 4;
end
    
if rul % SAE J211
    wd = 2 * pi * c * 2.0775;
else % ISO 6487
    wd = 2 * pi * c * 1.25 * 5 / 3;
end

wa = sin(wd * s / 2) / cos(wd * s / 2);

a(1) = wa ^ 2 / (1 + sqrt(2) * wa + wa ^ 2);
a(2) = 2 * a(1);
a(3) = a(1);

b(1) = -2 * (wa ^ 2 - 1) / (1 + sqrt(2) * wa + wa ^ 2);
b(2) = (-1 + sqrt(2) * wa - wa ^ 2) / (1 + sqrt(2) * wa + wa ^ 2);

y = x;
for i = 3 : length(t)
    y(i) = a(1) * x(i) + a(2) * x(i - 1) + a(3) * x(i - 2)...
           + b(1) * y(i - 1) + b(2) * y(i - 2);
end

if ch == 4
    y = y(end : -1 : 1);
    x = y;
    for i = 3 : length(t)
        y(i) = a(1) * x(i) + a(2) * x(i-1) + a(3) * x(i-2)...
               + b(1) * y(i - 1) + b(2) * y(i - 2);
    end
    y = y(end : -1 : 1);
end
