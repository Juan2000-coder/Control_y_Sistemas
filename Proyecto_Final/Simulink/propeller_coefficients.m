clc;clear;
%% Coeficientes de los propellers de a cuerdo a las fórmulas.
% A una velocidad de 1.52 m/s constantes a 1500 rpm del propeller
% consideran que el Thrust y el drag axial están perfectamente equilibrados
% y por lo tanto X_|u|u*|u|u = Xprop.

% Luego -X_|u|u1.52^2 = Xprop

% En el paper ponen un ángulo de deflexión con la aplicación del propeller
% a rpm constantes de -5.3, eso sería una rotación en sentido anti-horario
% visto desde atrás del AUV. Nosotros vamos a considerar un ángulo
% positivo.

% Ese torque se equilibra perfectamente con el torque en roll estático provocado por el
% peso del AUV en el centro de masa considerando la ubicación del centro de
% masa respecto del centro de buoyancy. K_prop = sin(roll_0)*W*z_cg. El
% ángulo es de 5.3 grados. Es decir que visto de atrás el propeller gira
% en sentido horario provocando un torque negativo en el sentido de X. Es
% decir, el centro de masa gira a la izquierda para contrarestar el torque
% positivo del propeller.

Xprop  = (1.51^2)*3.92;
Kprop = sin(deg2rad(5.3))*299*1.96e-2;
fprintf('Xprop   = %10.4f\n', Xprop);
fprintf('Kprop   = %10.4f\n', Kprop);