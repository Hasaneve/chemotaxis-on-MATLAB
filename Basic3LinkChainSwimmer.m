% Basic3LinkChainSwimmer.m
% STEP 1: Basic 3-Link Chain Swimmer
% This implements a simple multi-link swimmer in 2D
% Run this entire script to see the swimmer structure

clear; close all; clc;

%% 1. Define Swimmer Parameters
N_links = 4;        % Number of rigid links (3 hinges between them)
L_total = 1.0;      % Total length of swimmer
L_link = L_total / N_links;  % Length of each link

% Initial configuration: straight horizontal swimmer
theta = [0; 0; 0];  % Joint angles (3 hinges for 4 links)

%% 2. Calculate and Plot Initial Configuration
positions = calculatePositions(theta, L_link, N_links);

figure('Position', [100, 100, 800, 400]);

% Plot 1: Straight swimmer
subplot(1, 2, 1);
plot(positions(:, 1), positions(:, 2), 'b-o', 'LineWidth', 2, 'MarkerSize', 8);
hold on;
plot(positions(1, 1), positions(1, 2), 'go', 'MarkerSize', 12, 'LineWidth', 2); % Head
plot(positions(end, 1), positions(end, 2), 'ro', 'MarkerSize', 12, 'LineWidth', 2); % Tail
grid on; axis equal;
xlabel('x'); ylabel('y');
title('Configuration 1: Straight');
legend('Links', 'Head', 'Tail', 'Location', 'best');
xlim([-0.2, 1.2]); ylim([-0.6, 0.6]);

% Plot 2: Bent swimmer (like a sine wave)
subplot(1, 2, 2);
theta_bent = [pi/6; -pi/3; pi/6];  % Create a wavy shape
positions_bent = calculatePositions(theta_bent, L_link, N_links);

plot(positions_bent(:, 1), positions_bent(:, 2), 'b-o', 'LineWidth', 2, 'MarkerSize', 8);
hold on;
plot(positions_bent(1, 1), positions_bent(1, 2), 'go', 'MarkerSize', 12, 'LineWidth', 2);
plot(positions_bent(end, 1), positions_bent(end, 2), 'ro', 'MarkerSize', 12, 'LineWidth', 2);
grid on; axis equal;
xlabel('x'); ylabel('y');
title('Configuration 2: Bent (Wave-like)');
xlim([-0.2, 1.2]); ylim([-0.6, 0.6]);

%% 3. Display Information
fprintf('=== STEP 1 COMPLETE ===\n');
fprintf('Swimmer created with:\n');
fprintf('  - Number of links: %d\n', N_links);
fprintf('  - Number of hinges: %d\n', N_links - 1);
fprintf('  - Total length: %.2f\n', L_total);
fprintf('  - Link length: %.3f\n', L_link);
fprintf('\nInitial joint angles (rad): [%.3f, %.3f, %.3f]\n', theta);
fprintf('Initial joint angles (deg): [%.1f, %.1f, %.1f]\n', rad2deg(theta));
fprintf('\nHead position: (%.3f, %.3f)\n', positions(1, 1), positions(1, 2));
fprintf('Tail position: (%.3f, %.3f)\n', positions(end, 1), positions(end, 2));
fprintf('\n✓ Basic swimmer structure created successfully!\n');
fprintf('✓ Visualization shows straight and bent configurations\n');
fprintf('\nNext: Step 2 will add time evolution (swimming motion)\n');

%% Local function: must be at the end of the script
function positions = calculatePositions(theta, L_link, N_links)
    % positions: (N_links+1) x 2 matrix
    % Each row is [x, y] of a joint/endpoint
    
    positions = zeros(N_links + 1, 2);
    positions(1, :) = [0, 0];  % First point at origin
    
    % Current direction (starts pointing right)
    current_angle = 0;
    
    for i = 1:N_links
        % Update direction based on joint angle
        if i > 1
            current_angle = current_angle + theta(i-1);
        end
        
        % Calculate next position
        positions(i+1, 1) = positions(i, 1) + L_link * cos(current_angle);
        positions(i+1, 2) = positions(i, 2) + L_link * sin(current_angle);
    end
end
