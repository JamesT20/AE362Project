clc;
close all;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (a) read earth ephem from file
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ephemData = reader_ephemeris('ISSEphem.txt');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (b) take first state vector and propogate
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
stepSize = 10 * 60;
timeFrame = (height(ephemData) - 1) * stepSize;
stateVector = ephemData{1,:};
mu = 398600.4418;
predictedData = integrate_two_body_113(stateVector, mu, timeFrame, stepSize);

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
title('3D Orbital Trajectory Comparison');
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
title('Angular Momentum Comparison');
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
title('Specific Orbital Energy Comparison');
legend('Predicted', 'Real');
grid on;
