clear; clc; close all;

% Base system & speed bump parameters
m = 300;                    % kg
k = 20000;                  % N/m
c_crit = 2 * sqrt(k * m);   % Critical damping (~4899 N*s/m)
H = 0.1;                    % Bump height (m)
Tb = 0.1;                   % Bump duration (s)

zetas = [0.25, 1.0, 2.0];
labels = { ...
    'Underdamped (\zeta = 0.25)', ...
    'Critically Damped (\zeta = 1.0)', ...
    'Overdamped (\zeta = 2.0)'};

% 1. Create figure with fixed dimensions (18 cm x 11 cm) and white background
fig = figure('Name', 'Simulink Quarter-Car Response', ...
    'Color', 'w', ...
    'Units', 'centimeters', ...
    'Position', [2, 2, 18, 11]);
hold on; grid on;

% 2. Plot curves with thicker line widths
for i = 1:length(zetas)
    c = zetas(i) * c_crit;
    out = sim('quarter_car_sim');
    plot(out.x_out.Time, out.x_out.Data, ...
        'LineWidth', 2.2, ...
        'DisplayName', labels{i});
end

% 3. Style axes, tick labels, titles, and legend
ax = gca;
ax.FontSize = 11;       % Axis tick numbers
ax.LineWidth = 1.1;     % Axis border thickness
ax.GridAlpha = 0.25;    % Subtle grid lines

xlabel('Time (s)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Vertical Displacement x (m)', 'FontSize', 12, 'FontWeight', 'bold');
title('Quarter-Car Speed Bump Response (Simulink)', 'FontSize', 13);
legend('Location', 'northeast', 'FontSize', 10.5);

% 4. Export at 300 DPI
exportgraphics(fig, 'damping_comparison.png', 'Resolution', 300);
