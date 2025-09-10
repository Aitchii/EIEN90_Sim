close all; clear all; clc;

% Simulation parameters:
Ts = 1e-7;
Tsim = 10e-3;

% Application parameters:
V_dc = 540;
V_batt = 300;
R_batt = 0.1;
L = 3e-3;
f_sw = 10e3;

% Controller parameters:
alpha_c = 2*pi*1000;
kp = alpha_c * L;
ki = alpha_c * R_batt;