clear; clc; close all;

% Base system & speed bump parameters
m = 300;                    % kg
k = 20000;                  % N/m
c_crit = 2 * sqrt(k * m);   % Critical damping (~4899 N*s/m)
H = 0.1;                    % Bump height (m)
Tb = 0.1;                   % Bump duration (s)

zetas = [0.25, 1.0, 2.0];
labels = { ...
    '\zeta = 0.25 (Underdamped)', ...
    '\zeta = 1.00 (Critical)', ...
    '\zeta = 2.00 (Overdamped)'};

% Portfolio color palette (normalized RGB)
navy_bg   = [7, 19, 36] / 255;      % #071324 card background
cyan_line = [6, 182, 212] / 255;    % #06B6D4 primary accent
white_ln  = [248, 250, 252] / 255;  % #F8FAFC crisp white
slate_ln  = [148, 163, 184] / 255;  % #94A3B8 muted slate
grid_col  = [51, 92, 129] / 255;    % #335C81 subtle grid

colors = {cyan_line, white_ln, slate_ln};
styles = {'-', '--', ':'};
widths = [2.2, 2.0, 2.0];

% 1. Wide figure matching the card header aspect ratio
fig = figure('Name', 'Simulink Quarter-Car Response', ...
    'Color', navy_bg, ...
    'Units', 'centimeters', ...
    'Position', [2, 2, 18, 6.8]);
hold on;

% 2. Plot curves
for i = 1:length(zetas)
    c = zetas(i) * c_crit;
    out = sim('quarter_car_sim');
    plot(out.x_out.Time, out.x_out.Data, ...
        'Color', colors{i}, ...
        'LineStyle', styles{i}, ...
        'LineWidth', widths(i), ...
        'DisplayName', labels{i});
end

% 3. Style axes & dashed gridlines to match schematic cards
ax = gca;
ax.Color = navy_bg;
ax.XColor = slate_ln;
ax.YColor = slate_ln;
ax.GridColor = grid_col;
ax.GridAlpha = 0.45;
ax.GridLineStyle = '--';
ax.LineWidth = 1.1;
ax.FontSize = 10;
ax.FontName = 'Consolas';
grid on;
box off;

xlabel('Time t (s)', 'Color', slate_ln, 'FontSize', 10.5, 'FontName', 'Consolas');
ylabel('Displacement x (m)', 'Color', slate_ln, 'FontSize', 10.5, 'FontName', 'Consolas');

% 4. Borderless legend (no title needed since HTML card provides FIG 1.1 header)
lgd = legend('Location', 'northeast', 'FontSize', 9.5, 'FontName', 'Consolas');
lgd.TextColor = slate_ln;
lgd.Color = 'none';
lgd.EdgeColor = 'none';

% 5. Export at 300 DPI preserving the dark navy background
exportgraphics(fig, 'damping_comparison.png', ...
    'Resolution', 300, ...
    'BackgroundColor', 'current');
