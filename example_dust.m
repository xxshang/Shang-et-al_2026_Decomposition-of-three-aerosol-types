% example for Decomposition_3types

% ###### inputs ###### 
% input PDRs
dr_total_355 = 0.16;
dr_total_532 = 0.19;

% example of dust mixture, see Table 1 in Shang et al. 2025
lambda_355 = 355;
lambda_532 = 532;
% coarse-mode dust
dr_dc_355 = 0.27;
dr_dc_532 = 0.37;
bae_dc_355_532 = -0.2;
% fine-mode dust
dr_df_355 = 0.21;
dr_df_532 = 0.16;
bae_df_355_532 = 1.5;
% non-dust
dr_nd_355 = 0.05;
dr_nd_532 = 0.05;
bae_nd_355_532 = 2;

% ###### calculation ###### 
[phi_dc_532,phi_df_532,phi_nd_532,...
    phi_dc_355,phi_df_355,phi_nd_355] ...
    = Decomposition_3types(lambda_355,lambda_532, ...
    dr_total_355,dr_total_532, ...
    dr_dc_355,dr_dc_532,bae_dc_355_532, ...
    dr_df_355,dr_df_532,bae_df_355_532, ...
    dr_nd_355,dr_nd_532,bae_nd_355_532);

% ###### show results ###### 
fprintf(['Retrieved aerosol backscatter fracions at\n' ...
    '355 nm:\n  dc: %.2f, df: %.2f, nd: %.2f\n' ...
    '532 nm:\n  dc: %.2f, df: %.2f, nd: %.2f\n'], ...
    phi_dc_355,phi_df_355,phi_nd_355,phi_dc_532,phi_df_532,phi_nd_532)