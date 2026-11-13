%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Integrate numerically
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [result] = integrate_two_body(stateVector,mu,duration,stepSize)

    a = @(r) (-mu/norm(r)^3) * r;

    xlist = 0:stepSize:duration;

    ddt = @(t,y) [y(4:6); a(y(1:3))];

    % Initialize state history
    states = zeros(length(xlist),6);

    % Initial conditions
    states(1,:) = stateVector(:)';

    % RK4 integration
    for x = 2:length(xlist)

        % Previous state
        y = states(x-1,:)';
        % Current time
        t = xlist(x-1);
        % Time step
        h = xlist(x) - t;

        % RK4 calculations
        k1 = ddt(t,y);
        k2 = ddt(t+h/2, y+h*k1/2);
        k3 = ddt(t+h/2, y+h*k2/2);
        k4 = ddt(t+h, y+h*k3);

        % Calculate next state
        y_new = y + (h/6)*(k1+2*k2+2*k3+k4);

        % Store state
        states(x,:) = y_new';

    end

    % Output
    result.t = xlist(:);
    result.r = states(:,1:3);
    result.v = states(:,4:6);

end