%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Integrate with ode113 method
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [result] = integrate_two_body_113(stateVector,mu,duration)
    
    a = @(r) (-mu/norm(r)^3) * r;

    xlist = 0:10:duration;

    ddt = @(t,y) [y(4:6); a(y(1:3))];

    [t, states] = ode113(ddt, xlist, stateVector(:));

    result.t = t;
    result.r = states(:,1:3);
    result.v = states(:,4:6);

end