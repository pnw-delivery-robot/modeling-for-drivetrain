function demands = calc_drivetrain_demands(params)
% CALC_DRIVETRAIN_DEMANDS Calculates mechanical & drivetrain target demands
%   for a wheeled rover from user-specified operating targets.
%
%   Input:  params  (struct) - vehicle, geometry, and target fields
%   Output: demands (struct) - linear speed, torque, RPM, power, & force

% --- Constants & Unit Conversions ---
g = 9.80665;                        % m/s^2
in_to_m = 0.0254;
lb_to_kg = 0.45359237;
mps_to_mph = 2.23693629;

% Convert inputs to SI internally
m_kg       = params.total_mass_lb * lb_to_kg;
r_m        = params.wheel_radius_in * in_to_m;
theta_rad  = deg2rad(params.incline_deg);
N_motors   = params.num_driven_wheels;
G          = params.gear_ratio;
eta_gb     = params.gearbox_eff;
crr        = params.rolling_resistance;
sf         = params.safety_factor;

% --- 1. Wheel Speed -> Linear Speed ---
wheel_rpm   = params.target_wheel_rpm;
wheel_omega = wheel_rpm * (2 * pi / 60);       % rad/s
linear_mps  = wheel_omega * r_m;               % m/s
linear_mph  = linear_mps * mps_to_mph;         % mph

% --- 2. Road Load Forces (Total Vehicle) ---
F_gravity  = m_kg * g * sin(theta_rad);        % N (climb force)
F_rolling  = crr * m_kg * g * cos(theta_rad);  % N (rolling drag)
F_accel    = m_kg * params.target_accel_mps2;  % N (acceleration reserve)
F_total    = (F_gravity + F_rolling + F_accel) * sf;

% --- 3. Wheel Torque Demands ---
% If user provided an explicit target_wheel_torque_Nm (> 0), compare against physics
tau_wheel_from_physics = (F_total * r_m) / N_motors;   % N*m per driven wheel
if isfield(params, 'target_wheel_torque_Nm') && ~isempty(params.target_wheel_torque_Nm) && params.target_wheel_torque_Nm > 0
    tau_wheel_used = params.target_wheel_torque_Nm;
    torque_source  = 'User-Specified Wheel Torque';
else
    tau_wheel_used = tau_wheel_from_physics;
    torque_source  = 'Physics (Incline + Crr + Accel)';
end

% --- 4. Motor-Shaft Demands (Accounting for Gear Ratio & Gearbox Efficiency) ---
motor_rpm        = wheel_rpm * G;                         % RPM before gearbox
motor_omega      = wheel_omega * G;                       % rad/s before gearbox
tau_motor_Nm     = tau_wheel_used / (G * eta_gb);         % N*m at motor shaft
tau_motor_kgcm   = tau_motor_Nm * 10.197162;              % kg*cm (common datasheet unit)

% --- 5. Mechanical Power Demands ---
P_mech_wheel_each = tau_wheel_used * wheel_omega;         % W per wheel
P_mech_motor_each = tau_motor_Nm * motor_omega;           % W per motor (includes gearbox loss)
P_mech_total      = P_mech_motor_each * N_motors;         % W total mechanical demand

% --- 6. Recommended Motor Stall Torque (Peak-Efficiency Band: 10% - 20% of stall) ---
% Keeping operating torque at 10%-20% of stall generally maximizes brushed DC efficiency
tau_stall_min_Nm   = tau_wheel_used / 0.20;
tau_stall_ideal_Nm = tau_wheel_used / 0.15;

% --- Pack Output Struct (Easy to pass into eval_motor / eval_driver later) ---
demands = struct( ...
    'linear_speed_mps',        linear_mps, ...
    'linear_speed_mph',        linear_mph, ...
    'wheel_rpm',               wheel_rpm, ...
    'motor_rpm',               motor_rpm, ...
    'force_gravity_N',         F_gravity, ...
    'force_rolling_N',         F_rolling, ...
    'force_accel_N',           F_accel, ...
    'force_total_N',           F_total, ...
    'torque_source',           torque_source, ...
    'tau_wheel_physics_Nm',    tau_wheel_from_physics, ...
    'tau_wheel_Nm',            tau_wheel_used, ...
    'tau_wheel_kgcm',          tau_wheel_used * 10.197162, ...
    'tau_motor_Nm',            tau_motor_Nm, ...
    'tau_motor_kgcm',          tau_motor_kgcm, ...
    'power_mech_wheel_W',      P_mech_wheel_each, ...
    'power_mech_motor_W',      P_mech_motor_each, ...
    'power_mech_total_W',      P_mech_total, ...
    'rec_stall_torque_min_Nm', tau_stall_min_Nm, ...
    'rec_stall_torque_opt_Nm', tau_stall_ideal_Nm ...
    );
end