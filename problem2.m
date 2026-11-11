clc;
close all;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (a) read earth ephem from file
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ephemData = reader_ephemeris('EarthSunEphem.txt');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (b) take first state vector and propogate
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
stepSize = 24 * 3600;
timeFrame = (height(ephemData) - 1) * stepSize;
stateVector = ephemData{1,:};
mu          = 1.32712 * 10 ^ 11;
predictedData = integrate_two_body_113(stateVector, mu, timeFrame, stepSize);

fprintf('\n--- Day 1 Comparison ---\n');

fprintf('Predicted position:\n');
disp(predictedData.r(2,:));

fprintf('Real position:\n');
disp(ephemData{2,1:3});

fprintf('Position difference (km):\n');
disp(predictedData.r(2,:) - ephemData{2,1:3});

fprintf('Position error magnitude: %.6f km\n', ...
    norm(predictedData.r(2,:) - ephemData{2,1:3}));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (c) plot orbits
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Plot 3D orbital trajectories
figure;
plot3(predictedData.r(:,1), predictedData.r(:,2), predictedData.r(:,3),'b-', 'LineWidth', 1.5);
hold on;
plot3(ephemData.X,ephemData.Y,ephemData.Z,'r--', 'LineWidth', 1.5);
hold off;
xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');
title('Earth Trajectory Comparison');
legend('Predicted', 'Real');
grid on;
axis equal;
view(3);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(d) calculate and plot h,e
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
h_predicted_mag = calculate_ang_momentum(predictedData.r,predictedData.v);
h_real_mag      = calculate_ang_momentum([ephemData.X,ephemData.Y,ephemData.Z],[ephemData.VX,ephemData.VY,ephemData.VZ]);

e_sp_predicted  = calculate_sp_energy(predictedData.r,predictedData.v,mu);
e_sp_real       = calculate_sp_energy([ephemData.X,ephemData.Y,ephemData.Z],[ephemData.VX,ephemData.VY,ephemData.VZ],mu);

% Plot angular momentum
figure;
plot(predictedData.t/ (24 * 3600), h_predicted_mag, 'b-', 'LineWidth', 1.5);
hold on;
plot(predictedData.t/ (24 * 3600), h_real_mag, 'r--', 'LineWidth', 1.5);
hold off;

xlabel('Time (days)');
ylabel('Specific Angular Momentum (km^2/s)');
title('Earth Angular Momentum Comparison');
legend('Predicted', 'Real');
grid on;


% Plot specific orbital energy
figure;
plot(predictedData.t/ (24 * 3600), e_sp_predicted, 'b-', 'LineWidth', 1.5);
hold on;
plot(predictedData.t/ (24 * 3600), e_sp_real, 'r--', 'LineWidth', 1.5);
hold off;

xlabel('Time (days)');
ylabel('Specific Orbital Energy (km^2/s^2)');
title('Earth Specific Orbital Energy Comparison');
legend('Predicted', 'Real');
grid on;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(e) compute orbital elements of predicted orbit
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
r0 = predictedData.r(1, :);
v0 = predictedData.v(1, :);
h0 = cross(r0, v0);
e_vec = cross(v0, h0) / mu - r0 / norm(r0);
eccentricity = norm(e_vec);
specificEnergy = dot(v0, v0) / 2 - mu / norm(r0);
semiMajorAxis = -mu / (2 * specificEnergy);
orbitalPeriod = 2 * pi * sqrt(semiMajorAxis^3 / mu);
perigeeRadius = semiMajorAxis * (1 - eccentricity);
apogeeRadius = semiMajorAxis * (1 + eccentricity);

fprintf('Predicted orbit elements (heliocentric):\n');
fprintf('  Period: %.3f days (%.3f s)\n', orbitalPeriod / (24 * 3600), orbitalPeriod);
fprintf('  Eccentricity: %.8f\n', eccentricity);
fprintf('  Perigee/perihelion radius: %.3f km\n', perigeeRadius);
fprintf('  Apogee/aphelion radius: %.3f km\n', apogeeRadius);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(f) plot error metric
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
r_real = [ephemData.X, ephemData.Y, ephemData.Z];
relativePositionError = vecnorm(predictedData.r - r_real, 2, 2)./ vecnorm(r_real, 2, 2) * 100;

figure;
plot(predictedData.t / (24 * 3600), relativePositionError, 'k-', 'LineWidth', 1.5);
xlabel('Time (days)');
ylabel('Relative position error (%)');
title('Earth Propagated Trajectory Relative Error');
grid on;