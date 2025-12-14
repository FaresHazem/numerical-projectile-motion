clc;
clear;
close all;

% -------------------------
% Physical parameters
% -------------------------
g = 9.81;
m = 1.0;
k = 0.05;

% -------------------------
% Initial conditions
% -------------------------
x = 0;
y = 0;

V0 = 15;
theta = 45 * pi / 180;

vx = V0 * cos(theta);
vy = V0 * sin(theta);

% -------------------------
% Time settings
% -------------------------
dt = 0.1;
t_max = 5;
N = t_max / dt;

% -------------------------
% Storage
% -------------------------
x_vals = zeros(N,1);
y_vals = zeros(N,1);

% -------------------------
% RK4 loop
% -------------------------
for i = 1:N

    % Store position
    x_vals(i) = x;
    y_vals(i) = y;

    % ---------- k1 ----------
    v1 = sqrt(vx^2 + vy^2);

    k1_x  = vx;
    k1_y  = vy;
    k1_vx = -(k/m) * v1 * vx;
    k1_vy = -g - (k/m) * v1 * vy;

    % ---------- k2 ----------
    x2  = x  + 0.5 * dt * k1_x;
    y2  = y  + 0.5 * dt * k1_y;
    vx2 = vx + 0.5 * dt * k1_vx;
    vy2 = vy + 0.5 * dt * k1_vy;

    v2 = sqrt(vx2^2 + vy2^2);

    k2_x  = vx2;
    k2_y  = vy2;
    k2_vx = -(k/m) * v2 * vx2;
    k2_vy = -g - (k/m) * v2 * vy2;

    % ---------- k3 ----------
    x3  = x  + 0.5 * dt * k2_x;
    y3  = y  + 0.5 * dt * k2_y;
    vx3 = vx + 0.5 * dt * k2_vx;
    vy3 = vy + 0.5 * dt * k2_vy;

    v3 = sqrt(vx3^2 + vy3^2);

    k3_x  = vx3;
    k3_y  = vy3;
    k3_vx = -(k/m) * v3 * vx3;
    k3_vy = -g - (k/m) * v3 * vy3;

    % ---------- k4 ----------
    x4  = x  + dt * k3_x;
    y4  = y  + dt * k3_y;
    vx4 = vx + dt * k3_vx;
    vy4 = vy + dt * k3_vy;

    v4 = sqrt(vx4^2 + vy4^2);

    k4_x  = vx4;
    k4_y  = vy4;
    k4_vx = -(k/m) * v4 * vx4;
    k4_vy = -g - (k/m) * v4 * vy4;

    % ---------- RK4 update ----------
    x  = x  + (dt/6) * (k1_x  + 2*k2_x  + 2*k3_x  + k4_x);
    y  = y  + (dt/6) * (k1_y  + 2*k2_y  + 2*k3_y  + k4_y);
    vx = vx + (dt/6) * (k1_vx + 2*k2_vx + 2*k3_vx + k4_vx);
    vy = vy + (dt/6) * (k1_vy + 2*k2_vy + 2*k3_vy + k4_vy);

    % Stop when projectile hits ground
    if y < 0
        break;
    end
end

% -------------------------
% Plot
% -------------------------
figure;
plot(x_vals, y_vals, 'o-c');
grid on;
xlabel('x (m)');
ylabel('y (m)');
title('RK4 Method with Quadratic Drag');
