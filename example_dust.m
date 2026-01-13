% Shang et al. 2026 AMT
% example for Decomposition_3types and PDRs_curve_2types

%% ###### inputs ###### 
% input PDRs (particle linear depolarization ratios) of the mixture
dr_total_355 = 0.16;
dr_total_532 = 0.19;

% example of dust mixture, see Table 1 in Shang et al. 2026
lambda_355 = 355;
lambda_532 = 532;
% dr:   particle depolarization ratio
% bae:  backscatter-related Ångström exponent
% coarse dust (dc)
dr_dc_355 = 0.27;
dr_dc_532 = 0.37;
bae_dc_355_532 = -0.20;
% fine dust (df)
dr_df_355 = 0.21;
dr_df_532 = 0.16;
bae_df_355_532 = 1.50;
% spherical non-dust (nd)
dr_nd_355 = 0.05;
dr_nd_532 = 0.05;
bae_nd_355_532 = 2.00;

%% ###### calculation of 3 aerosol backscatter fractions ###### 
[phi_dc_532,phi_df_532,phi_nd_532,...
    phi_dc_355,phi_df_355,phi_nd_355] ...
    = Decomposition_3types(lambda_355,lambda_532, ...
    dr_total_355,dr_total_532, ...
    dr_dc_355,dr_dc_532,bae_dc_355_532, ...
    dr_df_355,dr_df_532,bae_df_355_532, ...
    dr_nd_355,dr_nd_532,bae_nd_355_532);

% ###### show results ###### 
fprintf('###### Calculation of 3 aerosol backscatter fractions\n')
fprintf(['For measure PDR355=%.2f & PDR532=%.2f,\n' ...
    'retrieved aerosol backscatter fracions at\n' ...
    '355 nm:\n  dc: %.2f, df: %.2f, nd: %.2f\n' ...
    '532 nm:\n  dc: %.2f, df: %.2f, nd: %.2f\n'], ...
    dr_total_355, dr_total_532,...
    phi_dc_355,phi_df_355,phi_nd_355, ...
    phi_dc_532,phi_df_532,phi_nd_532);

%% ###### PDRs relationship for 2 aerosol types ###### 
% input PDR at 532 nm of the mixture
PDR_532 = 0.2;

% calculate the corresponding PDR at 355, and the characteristic curve of PDRs
[PDR_355,PDR_355_curve,PDR_532_curve] ...
    = PDRs_curve_2types(PDR_532, ...
    lambda_355,lambda_532, ...
    dr_dc_355,dr_dc_532,bae_dc_355_532, ...
    dr_nd_355,dr_nd_532,bae_nd_355_532);

fprintf('###### PDRs relationship\n')
fprintf('For measured PDR532=%.2f,\n PDR355 should be %.2f\n',PDR_532,PDR_355);

% see Fig.1c in Shang et al. 2026
figure('Name','PDRs relationship for 2 aerosol types');
plot(PDR_532_curve,PDR_355_curve);hold all;
plot(PDR_532,PDR_355,'o');
xlabel('PDR 532');ylabel('PDR 355');
legend('Characteristic curve','Case','Location','best');