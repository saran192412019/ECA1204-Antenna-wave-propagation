clc;
clear;
close all;

%% Objective 1: Ground Wave Propagation
Pt = 10;                  % Transmitted Power (kW)
d = 1:500;                % Distance (km)

% Ground wave electric field
E_ground = (300 * sqrt(Pt)) ./ d;

%% Objective 2: Sky Wave Propagation
h = 250;                  % Ionospheric Height (km)
theta = 60;               % Angle of Incidence (degrees)
fc = 5;                   % Critical Frequency (MHz)

Skip_Distance = 2 * h * tand(theta);
MUF = fc / cosd(theta);

%% Objective 3: Comparative Analysis
Sky_Range = Skip_Distance * ones(size(d));

%% Display Results
fprintf('\n========== GROUND WAVE AND SKY WAVE ANALYSIS ==========\n');
fprintf('Transmitted Power       = %.2f kW\n', Pt);
fprintf('Ionospheric Height      = %.2f km\n', h);
fprintf('Skip Distance           = %.2f km\n', Skip_Distance);
fprintf('Maximum Usable Frequency= %.2f MHz\n', MUF);

%% Plot Graphs
figure('Name','Ground and Sky Wave Propagation','NumberTitle','off');

% Ground Wave
subplot(2,2,1)
plot(d, E_ground, 'b', 'LineWidth', 2);
grid on;
xlabel('Distance (km)');
ylabel('Field Strength (mV/m)');
title('Ground Wave Propagation');

% MUF
subplot(2,2,2)
bar(MUF);
grid on;
title('Maximum Usable Frequency');
ylabel('Frequency (MHz)');
set(gca,'XTickLabel',{'MUF'});

% Skip Distance
subplot(2,2,3)
bar(Skip_Distance);
grid on;
title('Skip Distance');
ylabel('Distance (km)');
set(gca,'XTickLabel',{'Sky Wave'});

% Combined Graph
subplot(2,2,4)
plot(d, E_ground, 'b', 'LineWidth', 2);
hold on;
plot(d, Sky_Range, 'r--', 'LineWidth', 2);
grid on;
xlabel('Distance (km)');
ylabel('Magnitude');
title('Combined Propagation Model');
legend('Ground Wave','Sky Wave');