clc;
clear;
close all;

% -------------------------
% Parameters
% -------------------------
g = 9.81;

V0 = 20;
theta = 45 * pi / 180;

vx = V0 * cos(theta);
vy = V0 * sin(theta);

% -------------------------
% Time settings
% -------------------------
dt = 0.05;
t_max = 3;
N = t_max / dt;

% -------------------------
% Initial conditions
% -------------------------
y = 0;

% -------------------------
% Storage
% -------------------------
t_vals = zeros(N,1);
y_num  = zeros(N,1);
y_exact = zeros(N,1);
error_y = zeros(N,1);

% -------------------------
% RK4 loop
% -------------------------
for i = 1:N

    t = (i-1) * dt;
    t_vals(i) = t;

    % Exact solution
    y_exact(i) = V0*sin(theta)*t - 0.5*g*t^2;

    % Numerical value
    y_num(i) = y;

    % Error
    error_y(i) = abs(y_num(i) - y_exact(i));

    % ---------- RK4 ----------
    k1_y  = vy;
    k1_vy = -g;

    k2_y  = vy + 0.5 * dt * k1_vy;
    k2_vy = -g;

    k3_y  = vy + 0.5 * dt * k2_vy;
    k3_vy = -g;

    k4_y  = vy + dt * k3_vy;
    k4_vy = -g;

    y  = y  + (dt/6)*(k1_y + 2*k2_y + 2*k3_y + k4_y);
    vy = vy + (dt/6)*(k1_vy + 2*k2_vy + 2*k3_vy + k4_vy);

end

% -------------------------
% Plot error
% -------------------------
figure;
plot(t_vals, error_y, 'o-r');
grid on;
xlabel('Time (s)');
ylabel('Vertical Error |y_{num} - y_{exact}|');
title('RK4 Method Error (No Air Resistance)');
