%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Integrate with ode45 method
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [result] = integrate_two_body_45(stateVector,mu,duration,stepSize)
    
    a = @(r) (-mu/norm(r)^3) * r;

    xlist = 0:stepSize:duration;

    ddt = @(t,y) [y(4:6); a(y(1:3))];

    [t, states] = ode45(ddt, xlist, stateVector(:));

    result.t = t;
    result.r = states(:,1:3);
    result.v = states(:,4:6);

end