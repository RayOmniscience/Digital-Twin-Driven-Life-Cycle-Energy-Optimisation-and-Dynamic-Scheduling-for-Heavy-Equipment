function P = params_nominal()
%PARAMS_NOMINAL  Nominal parameters for LHP digital twin (v1)
% Call this before sim: P = params_nominal(); assignin('base','P',P);

P = struct();

%% ===== Global / experiment =====
P.t_cycle_s = 60;                 % should match model Stop time
P.J_to_kWh  = 1/3.6e6;            % J -> kWh

%% ===== InputGenerator =====
P.v_rated_mps  = 0.20;            % rated speed (m/s), adjust to your machine
P.speed_ratio0 = 0.70;            % default (medium)
P.mode_op0     = 0;               % 0 smooth, 1 aggressive
P.load_ratio0  = 1.0;             % default full load
P.T_amb0       = 25;              % default ambient temp

%% ===== PlantTwin (mechanistic) =====
P.F_rated_N      = 50e6;          % rated force in N (e.g., 50 MN)
P.A_eff_m2       = 0.05;          % effective area in m^2
P.P_aux_W        = 5000;          % auxiliary power (W)
P.alpha_aux_loss = 1.0;           % aux portion treated as loss/heat (0~1)
P.eps_eta        = 1e-6;          % numerical safeguard for eta division

%% ===== Thermal (oil temperature) =====
P.C_th_J_per_C   = 2e5;           % thermal capacitance (J/°C)
P.h_th_W_per_C   = 80;            % heat transfer coeff (W/°C)
P.k_heat         = 1.0;           % heat conversion factor for P_loss (often 1)

%% ===== eta(T) mapping =====
P.T_ref_C    = 25;                % reference temperature
P.eta0       = 0.85;              % nominal efficiency at T_ref
P.k_eta_per_C = 0.001;            % eta drop per |T - T_ref|
P.eta_min    = 0.60;
P.eta_max    = 0.95;

P.T_oil_init_C = 25;              % Integrator IC (can be upgraded to Tamb)

end
