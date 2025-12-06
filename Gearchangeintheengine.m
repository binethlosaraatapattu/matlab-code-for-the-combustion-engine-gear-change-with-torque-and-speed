% RPM values for engine (input)
rpm = [2500 5000 6500];

% Torque input values
Ti = [160 200 200];   % Nm

% Gear ratios
i1 = 4;
i2 = 2.5;
i3 = 1;

% Efficiency
eta = 0.8;

% Output torques for each gear
T1 = eta * Ti * i1;   % Gear 1
T2 = eta * Ti * i2;   % Gear 2
T3 = eta * Ti * i3;   % Gear 3

% Output RPM for each gear
rpm1 = rpm / i1;
rpm2 = rpm / i2;
rpm3 = rpm / i3;

% Create smooth interpolation points
rpm_smooth1 = linspace(min(rpm1), max(rpm1), 200);
rpm_smooth2 = linspace(min(rpm2), max(rpm2), 200);
rpm_smooth3 = linspace(min(rpm3), max(rpm3), 200);

T_smooth1 = interp1(rpm1, T1, rpm_smooth1, 'pchip'); % smooth curve
T_smooth2 = interp1(rpm2, T2, rpm_smooth2, 'pchip');
T_smooth3 = interp1(rpm3, T3, rpm_smooth3, 'pchip');

% Plot
figure;
plot(rpm_smooth1, T_smooth1, 'LineWidth', 2); hold on;
plot(rpm_smooth2, T_smooth2, 'LineWidth', 2);
plot(rpm_smooth3, T_smooth3, 'LineWidth', 2);

% Labels
xlabel('Output RPM');
ylabel('Output Torque (Nm)');
title('Smooth Torque vs RPM for Different Gear Ratios');

% Legend
legend('Gear 1 (i=4)', 'Gear 2 (i=2.5)', 'Gear 3 (i=1)', 'Location', 'Best');

grid on;
