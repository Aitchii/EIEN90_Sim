close all; clear all; clc;

% Simulation parameters:
Ts = 0.1e-6;
Tsim = 100e-3;

% Application parameters:
V_ll = 400;
f_g = 50;

V_dc = 800;
f_sw = 10e3;

L_g = 200e-6;
R_g = 1e-4;

% Controller parameters:
alpha_c = 2*pi*1000;
kp = alpha_c * L_g;
ki = alpha_c^2 * L_g;
Ra = alpha_c * L_g - R_g;

% PLL parameters:
alpha_pll = alpha_c / 10;
gamma = alpha_pll/(V_ll/sqrt(3));
rho = alpha_pll^2/10/(V_ll/sqrt(3));

% Load parameters:
L_load = 5e-3;
I_rect = 300;