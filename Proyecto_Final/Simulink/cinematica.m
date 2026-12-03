function eta_dot = AUV_Kinematics(eta, nu)
%#codegen
% REMUS kinematics - Euler angles ZYX

phi   = eta(4);
theta = eta(5);
psi   = eta(6);

%% ROTACION: CUERPO A MARCO INERCIAL

R = [cos(psi)*cos(theta), ...
     cos(psi)*sin(theta)*sin(phi)-sin(psi)*cos(phi), ...
     cos(psi)*sin(theta)*cos(phi)+sin(psi)*sin(phi);

     sin(psi)*cos(theta), ...
     sin(psi)*sin(theta)*sin(phi)+cos(psi)*cos(phi), ...
     sin(psi)*sin(theta)*cos(phi)-cos(psi)*sin(phi);

     -sin(theta), ...
     cos(theta)*sin(phi), ...
     cos(theta)*cos(phi)];

%% TRANSFORMACION DE VELOCIDADES ANGULARES

T = [1, sin(phi)*tan(theta), cos(phi)*tan(theta);
     0, cos(phi),           -sin(phi);
     0, sin(phi)/cos(theta), cos(phi)/cos(theta)];

%% ECUACION CINEMATICA

J = [R,        zeros(3);
     zeros(3), T];

eta_dot = J*nu;

end