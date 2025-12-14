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
x = 0;
y = 0;

% -------------------------
% Storage
% -------------------------
t_vals = zeros(N,1);
y_num  = zeros(N,1);
y_exact = zeros(N,1);
error_y = zeros(N,1);

% -------------------------
% Euler loop
% -------------------------
for i = 1:N

    t = (i-1) * dt;
    t_vals(i) = t;

    % Exact solution
    y_exact(i) = V0*sin(theta)*t - 0.5*g*t^2;

    % Numerical solution
    y_num(i) = y;

    % Error
    error_y(i) = abs(y_num(i) - y_exact(i));

    % Euler update
    y  = y + dt * vy;
    vy = vy - dt * g;

end

% -------------------------
% Plot error
% -------------------------
figure;
plot(t_vals, error_y, 'o-');
grid on;
xlabel('Time (s)');
ylabel('Vertical Error |y_{num} - y_{exact}|');
title('Euler Method Error (No Air Resistance)');
