%% Project Assignment
% Simulation parameters:
Ts = 1e-6;
Tsim = 500e-3;


% Application parameters:
V_ll = 400;
f_g = 50;

V_dc = 800;
f_sw = 10e3;

L_dc = 3e-3;
L_g = 3e-3;
R_g = 0.1;

% Controller parameters:
alpha_c = 2*pi*1000;
kp = alpha_c * L_g;
ki = alpha_c^2 * L_g;
Ra = alpha_c * L_g - R_g;

kp_v = kp / 5;
ki_v = ki / 50;

% PLL parameters:
alpha_pll = alpha_c / 10;
gamma = alpha_pll/(V_ll/sqrt(3))
rho = alpha_pll^2/10/(V_ll/sqrt(3))

% Lightning parameters

Ipeak    = 100e3;     % 100 kA
tau1     = 1e-6;      % rise constant
tau2     = 350e-6;    % decay constant
t_strike = 0.6;
