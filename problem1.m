clc;
close all;

stateVector = [7000; 0; 0; 0; 7.546; 0];
mu = 398600.4418;
day = 2 * 24 * 3600;

data_method1 = integrate_two_body_45(stateVector, mu, day,60);
data_method2 = integrate_two_body_113(stateVector, mu, day,60);
data_method3 = integrate_two_body(stateVector, mu, day,60);

h1_mag = calculate_ang_momentum(data_method1.r,data_method1.v);
h2_mag = calculate_ang_momentum(data_method2.r,data_method2.v);
h3_mag = calculate_ang_momentum(data_method3.r,data_method3.v);

e_sp1 = calculate_sp_energy(data_method1.r,data_method1.v,mu);
e_sp2 = calculate_sp_energy(data_method2.r,data_method2.v,mu);
e_sp3 = calculate_sp_energy(data_method3.r,data_method3.v,mu);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c/d) plot Angular momentum of custom method
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot(data_method3.t, h3_mag, 'g-.', 'LineWidth', 1.5);

xlabel('Time (s)');
ylabel('Specific Angular Momentum (km^2/s)');
title('Angular Momentum (Custom Method)');
grid on;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c/d) plot orbital energy of cusom method
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot(data_method3.t, e_sp3, 'g-.', 'LineWidth', 1.5);

xlabel('Time (s)');
ylabel('Specific Orbital Energy (km^2/s^2)');
title('Specific Orbital Energy (Custom Method)');
grid on;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c) Plot of custom method over time
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot3(data_method3.r(:,1), data_method3.r(:,2), data_method3.r(:,3),'g-.', 'LineWidth', 1.5);

xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');
title('3D Orbital Trajectory (Custom Method)');
grid on;
axis equal;
view(3);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c/d) plot Angular momentum of all methods
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot(data_method1.t, h1_mag, 'b-', 'LineWidth', 1.5);
hold on;
plot(data_method2.t, h2_mag, 'r--', 'LineWidth', 1.5);
plot(data_method3.t, h3_mag, 'g-.', 'LineWidth', 1.5);
hold off;

xlabel('Time (s)');
ylabel('Specific Angular Momentum (km^2/s)');
title('Angular Momentum Comparison');
legend('RK45', 'RK113', 'Custom');
grid on;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c/d) plot orbital energy of all methods
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot(data_method1.t, e_sp1, 'b-', 'LineWidth', 1.5);
hold on;
plot(data_method2.t, e_sp2, 'r--', 'LineWidth', 1.5);
plot(data_method3.t, e_sp3, 'g-.', 'LineWidth', 1.5);
hold off;

xlabel('Time (s)');
ylabel('Specific Orbital Energy (km^2/s^2)');
title('Specific Orbital Energy Comparison');
legend('RK45', 'RK113', 'Custom');
grid on;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c) plot of both over time
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot3(data_method1.r(:,1), data_method1.r(:,2), data_method1.r(:,3),'b-', 'LineWidth', 1.5);
hold on;
plot3(data_method2.r(:,1), data_method2.r(:,2), data_method2.r(:,3),'r--', 'LineWidth', 1.5);
plot3(data_method3.r(:,1), data_method3.r(:,2), data_method3.r(:,3),'g-.', 'LineWidth', 1.5);
hold off;

xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');
title('3D Orbital Trajectory Comparison');
legend('RK45', 'RK113', 'Custom');
grid on;
axis equal;
view(3);
