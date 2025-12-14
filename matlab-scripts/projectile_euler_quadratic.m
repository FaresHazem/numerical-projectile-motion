clc;
clear;
close all;

% -------------------------
% Physical parameters
% -------------------------
g = 9.81;      % gravity (m/s^2)
m = 1.0;       % mass (kg)
k = 0.05;      % quadratic drag coefficient

% -------------------------
% Initial conditions
% -------------------------
x = 0;
y = 0;

V0 = 15;                   % launch speed (m/s)
theta = 45 * pi / 180;     % launch angle (radians)

vx = V0 * cos(theta);
vy = V0 * sin(theta);

% -------------------------
% Time settings
% -------------------------
dt = 0.1;
t_max = 5;
N = t_max / dt;

% -------------------------
% Storage for plotting
% -------------------------
x_vals = zeros(N,1);
y_vals = zeros(N,1);

% -------------------------
% Euler loop
% -------------------------
for i = 1:N

    % Store position
    x_vals(i) = x;
    y_vals(i) = y;

    % Speed magnitude
    v = sqrt(vx^2 + vy^2);

    % Accelerations
    ax = -(k/m) * v * vx;
    ay = -g - (k/m) * v * vy;

    % Euler update
    x  = x  + dt * vx;
    y  = y  + dt * vy;
    vx = vx + dt * ax;
    vy = vy + dt * ay;

    % Stop when projectile hits ground
    if y < 0
        break;
    end
end

% -------------------------
% Plot
% -------------------------
figure;
plot(x_vals, y_vals, 'o-g');
grid on;
xlabel('x (m)');
ylabel('y (m)');
title('Euler Method with Quadratic Drag');
