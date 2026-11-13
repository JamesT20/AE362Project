%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Integrate numerically
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [result] = integrate_two_body(stateVector,mu,duration,stepSize)

    a = @(r) (-mu/norm(r)^3) * r;

    xlist = 0:stepSize:duration;

    % Initialize arrays
    N = length(xlist);

    r = zeros(N,3);
    v = zeros(N,3);
    acc = zeros(N,3);

    % Initial conditions
    r(1,:) = stateVector(1:3);
    v(1,:) = stateVector(4:6);

    % Calculate initial acceleration
    acc(1,:) = a(r(1,:));

    % Iterate through each time step
    for x = 2:N

        % Previous step's values
        r_prev = r(x-1,:);
        v_prev = v(x-1,:);

        % Calculate current values
        acc(x,:) = a(r_prev);

        v(x,:) = v_prev + acc(x,:) * stepSize;

        r(x,:) = r_prev + v_prev * stepSize;

    end

    % Output
    result.t = xlist(:);
    result.r = r;
    result.v = v;

end