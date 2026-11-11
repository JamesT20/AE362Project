clc;
close all;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (b) read earth ephem from file
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ISSephemData = reader_ephemeris('ISSEphem.txt');
sunEphemData = reader_ephemeris('EarthSunEphem.txt');
stepSize = 1 * 60;
timeFrame = (height(ISSephemData) - 1) * stepSize;
earthStateVector = sunEphemData{1,:};
ISSStateVector = ISSephemData{1,:};
muSun = 1.32712 * 10 ^ 11;
muEarth = 398600.4418;
predictedEarthSunData = integrate_two_body_113(earthStateVector, muSun, timeFrame, stepSize);
predictedISSData      = integrate_two_body_113(ISSStateVector, muEarth, timeFrame, stepSize);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (a) Calculate SOI
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
earthSunDistance = vecnorm(predictedEarthSunData.r, 2, 2);
soiRadius = earthSunDistance .* (muEarth / muSun)^(2/5);
satelliteRadius = vecnorm(predictedISSData.r, 2, 2);

fprintf('Initial Earth SOI radius: %.1f km\n', soiRadius(1));
fprintf('Maximum ISS orbital radius: %.1f km\n', max(satelliteRadius));
fprintf('Maximum ISS radius / SOI radius: %.4f %%\n',100 * max(satelliteRadius ./ soiRadius));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (c.i) plot satellite orbit wrt earth
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot3(predictedISSData.r(:,1), predictedISSData.r(:,2), predictedISSData.r(:,3),'b-', 'LineWidth', 1.5);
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
realitiveR = predictedEarthSunData.r + predictedISSData.r;
realitiveV = predictedEarthSunData.v + predictedISSData.v;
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
e_sp_realitive  = calculate_sp_energy(realitiveR,realitiveV,muSun);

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