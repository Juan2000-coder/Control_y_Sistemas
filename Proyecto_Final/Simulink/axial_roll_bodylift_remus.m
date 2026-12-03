%% Coeficientes axiales, masa anadida en roll y body lift - REMUS
clear; clc;

%% Constantes
rho = 1030;                 % kg/m^3
d   = 1.91e-1;              % m
l   = 1.33;                 % m
Af  = 2.85e-2;              % m^2, area frontal

% PLACEHOLDER: Cd axial. 0.27 = medido en tow tank (texto del paper).
% Referencia: el X_u|u| de la tabla del paper (-1.62) corresponde a Cd ~ 0.11.
Cd  = 0.267;

beta = 0.2510;              % Blevins, l/d = 7.0 (alpha = 0.03585, beta = alpha*l/d)

%a_roll = 1.172e-1;          % m, altura de aleta usada en roll (texto del paper). Pero parece que usan (13.1 cm la máxima)
a_roll = 0.131;             %m
xf  = -6.85e-1;             % m, extremo de popa seccion de aletas
xf2 = -6.11e-1;             % m, extremo de proa seccion de aletas

cyb_deg = 0.003;            % Hoerner, 6.7 <= l/d <= 10, por grado

% PLACEHOLDER: centro de presion (valor del md). 0.65*l desde la proa daria xb2 - 0.65*l = -0.254
xcp = -0.254;             % m

%% 1. Drag axial
Xuu = -0.5*rho*Cd*Af;

%% 2. Masa anadida axial y en roll
Xud = -(4*beta*rho*pi/3)*(d/2)^3;
Kpd = -(2/pi)*rho*a_roll^4*(xf2 - xf);   % integrando constante porque no tenemos función de altura de aleta respecto de x

%% 3. Body lift
cyd_deg = (l/d)*cyb_deg;                 % por grado
cyd     = cyd_deg*(180/pi);              % por radian

Yuvl = -0.5*rho*d^2*cyd;
Zuwl = Yuvl;
Muwl = -xcp*Zuwl;     % M = -x*Z  ->  +0.5*rho*d^2*cyd*xcp
Nuvl = -Muwl;         % N = x*Y

%% Salida
fprintf('X_u|u|   = %10.4f\n', Xuu);
fprintf('X_udot   = %10.4f\n', Xud);
fprintf('K_pdot   = %10.5f\n', Kpd);
fprintf('Y_uv,l = Z_uw,l = %10.4f\n', Yuvl);
fprintf('M_uw,l   = %10.4f\n', Muwl);
fprintf('N_uv,l   = %10.4f\n', Nuvl);
