clc;
close all;

stateVector = [7000; 0; 0; 0; 7.546; 0];
mu = 398600.4418;
day = 2 * 24 * 3600;

data_method1 = integrate_two_body_45(stateVector, mu, day,60);
data_method2 = integrate_two_body_113(stateVector, mu, day,60);

h1_mag = calculate_ang_momentum(data_method1.r,data_method1.v);
h2_mag = calculate_ang_momentum(data_method2.r,data_method2.v);

e_sp1 = calculate_sp_energy(data_method1.r,data_method1.v,mu);
e_sp2 = calculate_sp_energy(data_method2.r,data_method2.v,mu);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c/d) plot Angular momentum
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot(data_method1.t, h1_mag, 'b-', 'LineWidth', 1.5);
hold on;
plot(data_method2.t, h2_mag, 'r--', 'LineWidth', 1.5);
hold off;

xlabel('Time (s)');
ylabel('Specific Angular Momentum (km^2/s)');
title('Angular Momentum Comparison');
legend('RK45', 'RK113');
grid on;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c/d) plot orbital energy
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot(data_method1.t, e_sp1, 'b-', 'LineWidth', 1.5);
hold on;
plot(data_method2.t, e_sp2, 'r--', 'LineWidth', 1.5);
hold off;

xlabel('Time (s)');
ylabel('Specific Orbital Energy (km^2/s^2)');
title('Specific Orbital Energy Comparison');
legend('RK45', 'RK113');
grid on;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%(c) plot of both over time
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
plot3(data_method1.r(:,1), data_method1.r(:,2), data_method1.r(:,3),'b-', 'LineWidth', 1.5);
hold on;
plot3(data_method2.r(:,1), data_method2.r(:,2), data_method2.r(:,3),'r--', 'LineWidth', 1.5);
hold off;

xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');
title('3D Orbital Trajectory Comparison');
legend('RK45', 'RK113');
grid on;
axis equal;
view(3);
