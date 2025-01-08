% Shang et al. 2025 EGUsphere
function [phi_a_2,phi_b_2,phi_c_2,...
    phi_a_1,phi_b_1,phi_c_1] ...
    = Decomposition_3types(lambda_1,lambda_2, ...
    dr_total_1,dr_total_2, ...
    dr_a_1,dr_a_2,bae_a, ...
    dr_b_1,dr_b_2,bae_b, ...
    dr_c_1,dr_c_2,bae_c)
% dr:   characteristic depolarization ratio
%       dr_total: commonly measured PDR
% bae:  backscatter-related Ångström exponent
% phi:  backscatter fraction
% e:    eta, backscatter color ratio
% type: _a or _b or _c
% lambda: _1 or _2, same unit

% ###### Eq.4 eta_x
e_a = (lambda_1/lambda_2).^(-bae_a);
e_b = (lambda_1/lambda_2).^(-bae_b);
e_c = (lambda_1/lambda_2).^(-bae_c);

% ###### Eq.17 Q_x(lambda_i)
Q_a_1 = (dr_total_1-dr_a_1)./(dr_a_1+1);
Q_a_2 = (dr_total_2-dr_a_2)./(dr_a_2+1);

Q_b_1 = (dr_total_1-dr_b_1)./(dr_b_1+1);
Q_b_2 = (dr_total_2-dr_b_2)./(dr_b_2+1);

Q_c_1 = (dr_total_1-dr_c_1)./(dr_c_1+1);
Q_c_2 = (dr_total_2-dr_c_2)./(dr_c_2+1);

% ###### Eq.19 
% ## aerosol type a
top_a_2 = e_b .* Q_b_1 .* Q_c_2 - e_c .* Q_c_1 .* Q_b_2;
bot_a_2 = e_a.*Q_a_1.*(Q_b_2-Q_c_2) + e_b.*Q_b_1.*(Q_c_2-Q_a_2) + e_c.*Q_c_1.*(Q_a_2-Q_b_2);
phi_a_2 = top_a_2./bot_a_2;

% ## aerosol type b
% b to a, a to b
top_b_2 = e_a .* Q_a_1 .* Q_c_2 - e_c .* Q_c_1 .* Q_a_2;
bot_b_2 = e_b.*Q_b_1.*(Q_a_2-Q_c_2) + e_a.*Q_a_1.*(Q_c_2-Q_b_2) + e_c.*Q_c_1.*(Q_b_2-Q_a_2);
phi_b_2 = top_b_2./bot_b_2;

% ## aerosol type c
% c to a, a to c
top_c_2 = e_b .* Q_b_1 .* Q_a_2 - e_a .* Q_a_1 .* Q_b_2;
bot_c_2 = e_c.*Q_c_1.*(Q_b_2-Q_a_2) + e_b.*Q_b_1.*(Q_a_2-Q_c_2) + e_a.*Q_a_1.*(Q_c_2-Q_b_2);
phi_c_2 = top_c_2./bot_c_2;
% phi_c_2 = 1-phi_a_2-phi_b_2;


%% convert phi(lambda2) to phi(lambda1)
phi_1_top_a = e_a .* phi_a_2;
phi_1_top_b = e_b .* phi_b_2;
phi_1_top_c = e_c .* phi_c_2;

phi_1_bot = e_a .* phi_a_2 + e_b .* phi_b_2 + e_c .* phi_c_2;

phi_a_1 = phi_1_top_a./phi_1_bot;
phi_b_1 = phi_1_top_b./phi_1_bot;
phi_c_1 = phi_1_top_c./phi_1_bot;