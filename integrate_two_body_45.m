%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Integrate with ode45 method
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [result] = integrate_two_body_45(stateVector,mu,duration,stepSize)
    
    a = @(r) (-mu/norm(r)^3) * r;

    xlist = 0:stepSize:duration;

    ddt = @(t,y) [y(4:6); a(y(1:3))];

    options = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
    [t, states] = ode45(ddt, xlist, stateVector(:), options);

    result.t = t;
    result.r = states(:,1:3);
    result.v = states(:,4:6);

end