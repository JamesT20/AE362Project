clc;
close all;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (a) Convert the satellite’s Earth-relative position (Question 3) from the non-rotating geo-
%centric frame to the Earth-fixed rotating frame, accounting for Earth’s rotation (a
%constant sidereal rate is an acceptable approximation).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ephemData = reader_ephemeris('ISSEphem.txt');
issPosition = [ephemData.X,ephemData.Y,ephemData.Z];

% Convert ecliptic to equatorial coordinates
% Rotation matrix for ecliptic to equatorial conversion
epsilon = deg2rad(23.43928);
R = [1, 0, 0;
     0, cos(epsilon), -sin(epsilon);
     0, sin(epsilon),  cos(epsilon)];
issPosition = (R * issPosition')';
% Earth's sidereal rotation rate (rad/s)
omega = 7.2921159e-5;

% time matrix to match the ephem data
t = (0:1440)' * 60;

% Earth's rotation angle over time (radians)
theta = omega * t;

% Apply rotation matrix
issPositionAdjusted(:,1) = issPosition(:,1).*cos(theta) + issPosition(:,2).*sin(theta);
issPositionAdjusted(:,2) = -issPosition(:,1).*sin(theta) + issPosition(:,2).*cos(theta);
issPositionAdjusted(:,3) = issPosition(:,3);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (b) Convert the resulting Earth-fixed Cartesian coordinates into latitude and longitude.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
x = issPositionAdjusted(:,1);
y = issPositionAdjusted(:,2);
z = issPositionAdjusted(:,3);

latitude    = atan2d(z, sqrt(x.^2 + y.^2));
longitude   = atan2d(y, x);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (c) Plot satellite ground track on world map
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Fix longitude wrapping
lonPlot = longitude;
latPlot = latitude;

jumps = find(abs(diff(longitude)) > 180);

lonPlot(jumps + 1) = NaN;
latPlot(jumps + 1) = NaN;

% Create geographic plot
figure;
geoplot(latPlot, lonPlot, 'y');
hold on;
geobasemap('satellite');

title('ISS Ground Track Over 24 Hours');
legend('ISS Ground Track');