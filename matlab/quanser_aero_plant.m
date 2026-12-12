%% Clear workspace and clear command window
clear;
clc;

%% Qunaser Aero Linear Model Parameters
% Moment of Inertia of helicopter body (kg-m^2)
L_body = 6.5*0.0254; % length of horizontal body (metal tube)
m_body = 0.094; % mass of horizontal body (metal tube) 
J_body = m_body * L_body^2 / 12; % horizontal cylinder rotating about CM
% 
% Moment of Inertia of yoke fork that rotates about yaw axis (kg-m^2)
m_yoke = 0.526; % mass of entire yoke assembly (kg)
% h_yoke = 9*0.0254; % height of yoke assembly (m)
r_fork = 0.04/2; % radius of each fork (approximated as cylinder)
J_yoke = 0.5*m_yoke*r_fork^2;
% 
% Moment of Inertia from motor + guard assembly about pivot (kg-m^2)
m_prop = 0.43; % mass of dc motor + shield + propeller shield
% m_motor = 0.203; % mass of dc motor
r_prop = 6.25*0.0254; % distance from CM to center of pitch axis
J_prop = m_prop * r_prop^2; % using parallel axis theorem
% 
% Equivalent Moment of Inertia about Pitch and Yaw Axis (kg-m^2)
Jp = J_body + 2*J_prop; % pitch: body and 2 props
Jy = J_body + 2*J_prop + J_yoke; % yaw: body, 2 props, and yoke
%
% Thrust-torque constant (N-m/V) [found experimentally]
Kpp = 0.0011; % (pre-production unit: 0.0015)
Kyy = 0.0022; % (pre-production unit: 0.0040)
Kpy = 0.0021; % thrust acting on pitch from yaw (pre-production unit: 0.0020)
Kyp = -0.0027; % thrust acting on yaw from pitch (pre-production unit: -0.0017)
% 
% Stiffness (N-m/rad)[found experimentally] 
Ksp = 0.037463;
% 
% Viscous damping (N-m-s/rad) [found experimentally]
Dp = 0.0071116; % pitch axis (pre-production unit: Dp = 0.0226) 
Dy = 0.0220; % yaw axis (pre-production unit: Dy = 0.0211)
% 



%% State-space model [omega; theta]
A = [0      0       1       0;
     0      0       0       1;
    -Ksp/Jp 0   -Dp/Jp      0;
     0      0       0 -Dy/Jy];


B = [0      0;
     0      0;
     Kpp/Jp  Kpy/Jp;
     Kyp/Jy  Kyy/Jy];

C = [1      0       0       0;
     0      1       0       0];

D = [0      0
    ;0      0];

% --- Create state-space model ---
plant = ss(A, B, C, D);

% --- Assign signal names ---
plant.InputName  = {'VoltagePitch','VoltageYaw'};
plant.InputUnit  = {'voltage','voltage'};

plant.OutputName = {'PitchAngularDisp', 'YawAngularDisp'};
plant.OutputUnit = {'rad', 'rad'};

% --- Display nicely ---
disp('--- DC Motor Plant ---')
fprintf('Input:\n   %s (%s)\n', plant.InputName{1}, plant.InputUnit{1})
fprintf('Outputs:\n')
for i = 1:length(plant.OutputName)
    fprintf('   %s (%s)\n', plant.OutputName{i}, plant.OutputUnit{i})
end

% --- Continuous-time state-space model ---
disp('--- Continuous-time State-Space Model ---')
[A,B,C,D] = ssdata(plant);
disp('State matrix A = ')
disp(A)
disp('Input matrix B = ')
disp(B)
disp('Output matrix C = ')
disp(C)
disp('Feedthrough matrix D = ')
disp(D)

% --- Check if the model depends on variable parameters ---
if exist('theta_sign','var')
    if theta_sign > 0
        disp('Note: Using model for positive state condition (e.g., θ > 0)')
    else
        disp('Note: Using model for negative state condition (e.g., θ < 0)')
    end
else
    disp('Note: Using nominal (linearized) model')
end
