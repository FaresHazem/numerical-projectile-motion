clc;
clear;
close all;

% -------------------------
% Physical parameters
% -------------------------
g = 9.81;      % gravity (m/s^2)
m = 1.0;       % mass (kg)
b = 0.2;       % linear drag coefficient (kg/s)

% -------------------------
% Initial conditions
% -------------------------
x = 0;         % initial x position
y = 0;         % initial y position

vx = 10;       % initial x velocity (m/s)
vy = 10;       % initial y velocity (m/s)

% -------------------------
% Time settings
% -------------------------
dt = 0.1;      % time step (seconds)
t_max = 5;     % maximum simulation time
N = t_max / dt;

% -------------------------
% Storage (for plotting)
% -------------------------
x_vals = zeros(N,1);
y_vals = zeros(N,1);

% -------------------------
% Euler method loop
% -------------------------
for i = 1:N

    % Store current position
    x_vals(i) = x;
    y_vals(i) = y;

    % Compute accelerations
    ax = -(b/m) * vx;
    ay = -g - (b/m) * vy;

    % Euler updates
    x = x + dt * vx;
    y = y + dt * vy;

    vx = vx + dt * ax;
    vy = vy + dt * ay;

    % Stop if projectile hits the ground
    if y < 0
        break;
    end
end

% -------------------------
% Plot trajectory
% -------------------------
figure;
plot(x_vals, y_vals, 'o-');
grid on;
xlabel('x (m)');
ylabel('y (m)');
title('Projectile Motion (Euler Method, Linear Drag)');
