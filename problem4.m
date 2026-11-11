clc;
close all;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (b) read earth ephem from file
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ISSephemData = reader_ephemeris('ISSEphem.txt');
sunEphemData = reader_ephemeris('EarthSunEphem.txt');
stepSize = 1 * 60;
timeFrame = (height(ISSephemData) - 1) * stepSize;
stateVector = sunEphemData{1,:};
mu = 1.32712 * 10 ^ 11;
predictedEarthSunData = integrate_two_body_113(stateVector, mu, timeFrame, stepSize);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (c.i) plot satellite orbit wrt earth
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot3(ISSephemData.X,ISSephemData.Y,ISSephemData.Z,'r--', 'LineWidth', 1.5);
hold off;
xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');
title('ISS orbit with respect to Earth');
grid on;
view(3);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (c.ii) plot Earth orbit wrt Sun
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot3(predictedEarthSunData.r(:,1), predictedEarthSunData.r(:,2), predictedEarthSunData.r(:,3),'b-', 'LineWidth', 1.5);
hold off;
xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');
title('Earth with respect to Sun');
grid on;
view(3);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (c.iii) plot combined trajectory wrt sun
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
realitiveR = predictedEarthSunData.r + [ISSephemData.X,ISSephemData.Y,ISSephemData.Z];
realitiveV = predictedEarthSunData.v + [ISSephemData.VX,ISSephemData.VY,ISSephemData.VZ];
size(realitiveR)
figure;
plot3(realitiveR(:,1), realitiveR(:,2), realitiveR(:,3), 'b.-')
hold off;
title('ISS orbit with respect to Sun');
axis equal;
grid on;
view(3);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (e) plot h,e of the realitive state vector
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
h_realitive     = calculate_ang_momentum(realitiveR,realitiveV);
e_sp_realitive  = calculate_sp_energy(realitiveR,realitiveV,mu);

% Plot angular momentum
figure;
plot(predictedEarthSunData.t, h_realitive, 'b-', 'LineWidth', 1.5);

xlabel('Time (s)');
ylabel('Specific Angular Momentum (km^2/s)');
title('Angular Momentum Comparison');
grid on;


% Plot specific orbital energy
figure;
plot(predictedEarthSunData.t, e_sp_realitive, 'b-', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Specific Orbital Energy (km^2/s^2)');
title('Specific Orbital Energy Comparison');
grid on;