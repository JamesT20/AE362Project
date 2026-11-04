%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Calculate Specific Energy
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [e] = calculate_sp_energy(r,v,mu)
    v_mag = vecnorm(v, 2, 2);
    r_mag = vecnorm(r, 2, 2);
    e = v_mag.^2 / 2 - mu ./ r_mag;
end