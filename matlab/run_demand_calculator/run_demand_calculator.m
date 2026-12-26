%% Interactive Rover Target Demand Calculator
% Calls calc_drivetrain_demands.m (scalable for future full-architecture sweeps)
clear; clc;
% The calculator lives in the folder beside this one, so MATLAB needs to be told where it is.
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'calc_drivetrain_demands'));

fprintf('=== Rover Drivetrain Demand Calculator ===\n');
fprintf('Press [Enter] at any prompt to use the [default] value.\n\n');

params = struct();
params.total_mass_lb      = prompt_default('Total rover mass, loaded (lb)',         55);
params.wheel_radius_in    = prompt_default('Wheel radius (in)',                      3.94);
params.num_driven_wheels  = prompt_default('Number of driven wheels',                2);
params.incline_deg        = prompt_default('Continuous incline angle (deg)',         3.0);
params.rolling_resistance = prompt_default('Rolling resistance Crr (0.02 sidewalk)', 0.02);
params.target_accel_mps2  = prompt_default('Target acceleration reserve (m/s^2)',    0.20);
params.safety_factor      = prompt_default('Load safety factor (1.0 - 1.5)',         1.0);
params.target_wheel_rpm   = prompt_default('Target wheel speed (RPM)',               70);
params.gear_ratio         = prompt_default('Gearbox ratio (e.g., 71.2 for 71.2:1)',  71.2);
params.gearbox_eff        = prompt_default('Gearbox efficiency (0.70 - 0.90)',       0.80);

% Optional override: leave at 0 to compute wheel torque from incline/mass physics
params.target_wheel_torque_Nm = prompt_default( ...
    'Target wheel torque override per wheel (N*m, 0 = auto from physics)', 0);

% Run modular function
d = calc_drivetrain_demands(params);

% --- Print Formatted Engineering Report ---
fprintf('\n================ DEMAND SUMMARY ================\n');
fprintf('Torque Basis          : %s\n', d.torque_source);
fprintf('Linear Speed          : %.2f m/s  (%.2f mph)\n', d.linear_speed_mps, d.linear_speed_mph);
fprintf('Wheel / Motor Speed   : %.1f RPM wheel  |  %.0f RPM motor shaft\n', d.wheel_rpm, d.motor_rpm);
fprintf('------------------------------------------------\n');
fprintf('Gravity Force (Total) : %.2f N\n', d.force_gravity_N);
fprintf('Rolling Drag (Total)  : %.2f N\n', d.force_rolling_N);
fprintf('Accel Force (Total)   : %.2f N\n', d.force_accel_N);
fprintf('Total Tractive Force  : %.2f N\n', d.force_total_N);
fprintf('------------------------------------------------\n');
fprintf('Wheel Torque (Physics): %.3f N*m / wheel\n', d.tau_wheel_physics_Nm);
fprintf('Wheel Torque (Used)   : %.3f N*m  (%.2f kg*cm) / wheel\n', d.tau_wheel_Nm, d.tau_wheel_kgcm);
fprintf('Motor Shaft Torque    : %.4f N*m  (%.3f kg*cm) / motor (pre-gearbox)\n', d.tau_motor_Nm, d.tau_motor_kgcm);
fprintf('------------------------------------------------\n');
fprintf('Mech Power per Wheel  : %.2f W\n', d.power_mech_wheel_W);
fprintf('Mech Power per Motor  : %.2f W  (includes gearbox loss)\n', d.power_mech_motor_W);
fprintf('Total Drivetrain Pmech: %.2f W\n', d.power_mech_total_W);
fprintf('------------------------------------------------\n');
fprintf('Target Gearbox Stall  : %.2f - %.2f N*m (for 15%%-20%% load sweet spot)\n', ...
    d.rec_stall_torque_opt_Nm, d.rec_stall_torque_min_Nm);
fprintf('================================================\n');

% --- Local helper for clean default prompts ---
function val = prompt_default(label, default_val)
str = input(sprintf('%s [%g]: ', label, default_val), 's');
if isempty(strtrim(str))
    val = default_val;
else
    val = str2double(str);
    if isnan(val)
        error('"%s" is not a number. Type digits only, for example 55.', strtrim(str));
    end
end
end