clear, clc, close all

% Constants
global R_e
global R
global g
global gammaNonCompressible
global m_to_ft
R_e = 6.356766*10^6; % [m]
R = 287.1; % in  J/(kg*K)
g = 9.80665; % in m/s²
gammaNonCompressible = 1.4;
m_to_ft = 3.28083992;

% Test
% [M, q_bar] = getMach(0, 65616.8);
% isa_test();
% disp("The mach number is: " + M);
% disp("The dynamic pressure is [hPa]: " + q_bar/100)
plot_atmosphere();
