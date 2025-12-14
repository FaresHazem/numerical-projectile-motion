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
% Storage for plotting
% -------------------------
x_vals = zeros(N,1);
y_vals = zeros(N,1);

% -------------------------
% RK4 Method Loop
% -------------------------
for i = 1:N

    % Store current position
    x_vals(i) = x;
    y_vals(i) = y;

    % ---------- k1 ----------
    k1_x  = vx;
    k1_y  = vy;
    k1_vx = -(b/m) * vx;
    k1_vy = -g - (b/m) * vy;

    % ---------- k2 ----------
    x2  = x  + 0.5 * dt * k1_x;
    y2  = y  + 0.5 * dt * k1_y;
    vx2 = vx + 0.5 * dt * k1_vx;
    vy2 = vy + 0.5 * dt * k1_vy;

    k2_x  = vx2;
    k2_y  = vy2;
    k2_vx = -(b/m) * vx2;
    k2_vy = -g - (b/m) * vy2;

    % ---------- k3 ----------
    x3  = x  + 0.5 * dt * k2_x;
    y3  = y  + 0.5 * dt * k2_y;
    vx3 = vx + 0.5 * dt * k2_vx;
    vy3 = vy + 0.5 * dt * k2_vy;

    k3_x  = vx3;
    k3_y  = vy3;
    k3_vx = -(b/m) * vx3;
    k3_vy = -g - (b/m) * vy3;

    % ---------- k4 ----------
    x4  = x  + dt * k3_x;
    y4  = y  + dt * k3_y;
    vx4 = vx + dt * k3_vx;
    vy4 = vy + dt * k3_vy;

    k4_x  = vx4;
    k4_y  = vy4;
    k4_vx = -(b/m) * vx4;
    k4_vy = -g - (b/m) * vy4;

    % ---------- RK4 Update ----------
    x  = x  + (dt/6) * (k1_x  + 2*k2_x  + 2*k3_x  + k4_x);
    y  = y  + (dt/6) * (k1_y  + 2*k2_y  + 2*k3_y  + k4_y);
    vx = vx + (dt/6) * (k1_vx + 2*k2_vx + 2*k3_vx + k4_vx);
    vy = vy + (dt/6) * (k1_vy + 2*k2_vy + 2*k3_vy + k4_vy);

    % Stop if projectile hits ground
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
title('Projectile Motion (RK4 Method, Linear Drag)');
