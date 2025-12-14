clc;
clear;
close all;

% -------------------------
% Physical parameters
% -------------------------
g = 9.81;
m = 1.0;
k = 0.05;      % quadratic drag coefficient

V0 = 20;       % launch speed (m/s)

% -------------------------
% Angle sweep
% -------------------------
angles = 5:1:90;                 % degrees
heights = zeros(length(angles),1);

% -------------------------
% Time settings
% -------------------------
dt = 0.1;
t_max = 10;
N = t_max / dt;

% -------------------------
% Loop over angles
% -------------------------
for a = 1:length(angles)

    theta = angles(a) * pi / 180;

    % Initial conditions
    x = 0;
    y = 0;

    vx = V0 * cos(theta);
    vy = V0 * sin(theta);

    % Initialize maximum height for this angle
    max_height = 0;

    % Time stepping
    for i = 1:N

        % Update maximum height
        max_height = max(max_height, y);

        % ---------- RK4 ----------
        v1 = sqrt(vx^2 + vy^2);
        k1_x  = vx;
        k1_y  = vy;
        k1_vx = -(k/m) * v1 * vx;
        k1_vy = -g - (k/m) * v1 * vy;

        x2  = x  + 0.5 * dt * k1_x;
        y2  = y  + 0.5 * dt * k1_y;
        vx2 = vx + 0.5 * dt * k1_vx;
        vy2 = vy + 0.5 * dt * k1_vy;

        v2 = sqrt(vx2^2 + vy2^2);
        k2_x  = vx2;
        k2_y  = vy2;
        k2_vx = -(k/m) * v2 * vx2;
        k2_vy = -g - (k/m) * v2 * vy2;

        x3  = x  + 0.5 * dt * k2_x;
        y3  = y  + 0.5 * dt * k2_y;
        vx3 = vx + 0.5 * dt * k2_vx;
        vy3 = vy + 0.5 * dt * k2_vy;

        v3 = sqrt(vx3^2 + vy3^2);
        k3_x  = vx3;
        k3_y  = vy3;
        k3_vx = -(k/m) * v3 * vx3;
        k3_vy = -g - (k/m) * v3 * vy3;

        x4  = x  + dt * k3_x;
        y4  = y  + dt * k3_y;
        vx4 = vx + dt * k3_vx;
        vy4 = vy + dt * k3_vy;

        v4 = sqrt(vx4^2 + vy4^2);
        k4_x  = vx4;
        k4_y  = vy4;
        k4_vx = -(k/m) * v4 * vx4;
        k4_vy = -g - (k/m) * v4 * vy4;

        % RK4 update
        x  = x  + (dt/6) * (k1_x  + 2*k2_x  + 2*k3_x  + k4_x);
        y  = y  + (dt/6) * (k1_y  + 2*k2_y  + 2*k3_y  + k4_y);
        vx = vx + (dt/6) * (k1_vx + 2*k2_vx + 2*k3_vx + k4_vx);
        vy = vy + (dt/6) * (k1_vy + 2*k2_vy + 2*k3_vy + k4_vy);

        % Stop if projectile hits the ground
        if y < 0
            break;
        end
    end

    % Store max height for this angle
    heights(a) = max_height;
end

% -------------------------
% Find optimal angle
% -------------------------
[max_height_overall, idx] = max(heights);
best_angle = angles(idx);

fprintf('Maximum height = %.2f m at angle = %.1f degrees\n', ...
        max_height_overall, best_angle);

% -------------------------
% Plot results
% -------------------------
figure;
plot(angles, heights, 'o-c');
grid on;
xlabel('Launch Angle (degrees)');
ylabel('Maximum Height (m)');
title('Maximum Height vs Launch Angle (Quadratic Drag)');
