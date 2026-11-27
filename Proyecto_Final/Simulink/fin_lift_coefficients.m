%% Coeficientes de lift de las aletas - REMUS
clear; clc;

%% Constantes y geometria
rho   = 1030;                % kg/m^3
S_fin = 6.65e-3;             % m^2, area de una aleta
b_fin = 8.57e-2;              % m, semienvergadura de una aleta
x_fin = -6.38e-1;             % m, brazo respecto al origen en el CB

a_bar = 0.9;                 % Factor de pendiente de lift del perfil

%% 1. Pendiente de lift
AR_fin = b_fin^2/S_fin;
AR_e   = 2*AR_fin;            % Par de aletas simetricas

cLalpha = 1/(1/(2*a_bar*pi) + 1/(pi*AR_e));   % 1/rad

%% 2. Fuerzas laterales y de control
% S_fin es el area de una aleta. El factor 2 del par cancela el 1/2
% de la presion dinamica: A_fin = rho*cLalpha*S_fin.
A_fin = rho*cLalpha*S_fin;

Y_uu_delta_r =  A_fin;
Y_uv_f       = -A_fin;
Z_uu_delta_s = -A_fin;
Z_uw_f       = -A_fin;
Y_ur_f       = -A_fin*x_fin;
Z_uq_f       =  A_fin*x_fin;

%% 3. Momentos
M_uu_delta_s =  A_fin*x_fin;
M_uw_f       =  A_fin*x_fin;
N_uu_delta_r =  A_fin*x_fin;
N_uv_f       = -A_fin*x_fin;
M_uq_f       = -A_fin*x_fin^2;
N_ur_f       = -A_fin*x_fin^2;

%% Salida
fprintf('AR_fin          = %10.4f\n', AR_fin);
fprintf('AR_e            = %10.4f\n', AR_e);
fprintf('cLalpha         = %10.4f (1/rad)\n', cLalpha);
fprintf('A_fin           = %10.4f (kg/m)\n', A_fin);

fprintf('\nFuerzas y control:\n');
fprintf('Y_uu_delta_r    = %10.4f\n', Y_uu_delta_r);
fprintf('Y_uv_f          = %10.4f\n', Y_uv_f);
fprintf('Z_uu_delta_s    = %10.4f\n', Z_uu_delta_s);
fprintf('Z_uw_f          = %10.4f\n', Z_uw_f);
fprintf('Y_ur_f          = %10.4f\n', Y_ur_f);
fprintf('Z_uq_f          = %10.4f\n', Z_uq_f);

fprintf('\nMomentos:\n');
fprintf('M_uu_delta_s    = %10.4f\n', M_uu_delta_s);
fprintf('M_uw_f          = %10.4f\n', M_uw_f);
fprintf('N_uu_delta_r    = %10.4f\n', N_uu_delta_r);
fprintf('N_uv_f          = %10.4f\n', N_uv_f);
fprintf('M_uq_f          = %10.4f\n', M_uq_f);
fprintf('N_ur_f          = %10.4f\n', N_ur_f);
