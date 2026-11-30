clear; clc; close all;

% System & speed bump parameters
m = 300;                    % kg
k = 20000;                  % N/m
c_crit = 2 * sqrt(k * m);   % Critical damping (~4899 N*s/m)
H = 0.1;                    % Bump height (m)
Tb = 0.1;                   % Bump duration (s)

% Sweep damping ratio from underdamped (0.15) to overdamped (2.5)
zeta_sweep = linspace(0.15, 2.5, 45);
peak_acc = zeros(size(zeta_sweep));
settling_time = zeros(size(zeta_sweep));

for i = 1:length(zeta_sweep)
    c = zeta_sweep(i) * c_crit;
    out = sim('quarter_car_sim', 'StopTime', '4');
    
    t = out.x_out.Time;
    x = out.x_out.Data;
    acc = out.a_out.Data;
    
    % Peak vertical acceleration (ride discomfort metric)
    peak_acc(i) = max(abs(acc));
    
    % 2% settling time relative to peak displacement
    thresh = 0.02 * max(abs(x));
    idx = find(abs(x) > thresh, 1, 'last');
    settling_time(i) = t(idx);
end

% Plot trade-off curve with portfolio styling
fig = figure('Name', 'Ride Comfort vs Settling Time', ...
    'Color', 'w', ...
    'Units', 'centimeters', ...
    'Position', [2, 2, 18, 11]);
hold on; grid on;

plot(settling_time, peak_acc, '-', 'Color', [0.75 0.75 0.75], 'LineWidth', 1.2);
scatter(settling_time, peak_acc, 55, zeta_sweep, 'filled', 'MarkerEdgeColor', 'k', 'LineWidth', 0.5);

cb = colorbar;
cb.Label.String = 'Damping Ratio \zeta';
cb.Label.FontSize = 11;
cb.Label.FontWeight = 'bold';

ax = gca;
ax.FontSize = 11;
ax.LineWidth = 1.1;
ax.GridAlpha = 0.25;

xlabel('2% Settling Time (s)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Peak Vertical Acceleration (m/s^2)', 'FontSize', 12, 'FontWeight', 'bold');
title('Quarter-Car Suspension Trade-Off: Comfort vs. Settling Time', 'FontSize', 13);

% Export at 300 DPI
exportgraphics(fig, 'tradeoff_plot.png', 'Resolution', 300);