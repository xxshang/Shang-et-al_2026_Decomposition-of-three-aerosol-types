% Shang et al. 2026 AMT
function [dr_total_1,dr_total_1_curve,dr_total_2_curve] ...
    = PDRs_curve_2types(dr_total_2, ...
    lambda_1,lambda_2, ...
    dr_a_1,dr_a_2,bae_a, ...
    dr_b_1,dr_b_2,bae_b)
% Aerosol type: _a or _b
%       (e.g., coarse dust, spherical non-dust aerosols)
% Aerosol mixture of two externally mixed aerosol types: _total
% Wavelength / lambda: _1 or _2, same unit
%       (e.g., 355 nm, 532 nm)
% dr:   particle depolarization ratio for pure aerosol type (a, b, c) or the mixture (total)
%       dr_total: commonly measured PDR
% bae:  backscatter-related Ångström exponent
% e:    eta, backscatter color ratio

% ###### Eq.4 eta_x
e_a = (lambda_1/lambda_2).^(-bae_a);
e_b = (lambda_1/lambda_2).^(-bae_b);

% ###### Eq.13
top = dr_a_1*e_a*(dr_b_1+1)*(dr_a_2+1)*(dr_b_2-dr_total_2) + dr_b_1*e_b*(dr_a_1+1)*(dr_b_2+1)*(dr_total_2-dr_a_2);
bot = e_a*(dr_b_1+1)*(dr_a_2+1)*(dr_b_2-dr_total_2) + e_b*(dr_a_1+1)*(dr_b_2+1)*(dr_total_2-dr_a_2);
dr_total_1 = top./bot;

%% ###### characteristic curve
dr_total_2_curve = min(dr_a_2,dr_b_2):0.01:max(dr_a_2,dr_b_2);

% ###### Eq.13
top_curve = dr_a_1*e_a*(dr_b_1+1)*(dr_a_2+1)*(dr_b_2-dr_total_2_curve) + dr_b_1*e_b*(dr_a_1+1)*(dr_b_2+1)*(dr_total_2_curve-dr_a_2);
bot_curve = e_a*(dr_b_1+1)*(dr_a_2+1)*(dr_b_2-dr_total_2_curve) + e_b*(dr_a_1+1)*(dr_b_2+1)*(dr_total_2_curve-dr_a_2);
dr_total_1_curve = top_curve./bot_curve;
