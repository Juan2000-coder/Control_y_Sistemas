function nu_dot = AUV_Dynamics(eta, nu, delta_s, delta_r, tau_prop)
%#codegen
% REMUS 6-DOF dynamics

%% 1. MATRIZ DE CORIOLIS

nu1 = nu(1:3);
nu2 = nu(4:6);

M11 = M(1:3,1:3);
M12 = M(1:3,4:6);
M21 = M(4:6,1:3);
M22 = M(4:6,4:6);

P = M11*nu1 + M12*nu2;
H = M21*nu1 + M22*nu2;

SP = [0,    -P(3),  P(2);
      P(3),  0,    -P(1);
     -P(2),  P(1),  0];

SH = [0,    -H(3),  H(2);
      H(3),  0,    -H(1);
     -H(2),  H(1),  0];

C = [zeros(3), -SP;
     -SP,      -SH];

%% 2. DRAG CUADRATICO

u = nu(1);
v = nu(2);
w = nu(3);

p = nu(4);
q = nu(5);
r = nu(6);

tau_drag = [Xuu*u*abs(u);

            Yvv*v*abs(v) + Yrrd*r*abs(r);

            Zww*w*abs(w) + Zqqd*q*abs(q);

            Kpp*p*abs(p);

            Mwwd*w*abs(w) + Mqq*q*abs(q);

            Nvvd*v*abs(v) + Nrr*r*abs(r)];

%% 3. LIFT DEL CUERPO Y ALETAS

tau_lift = u*(L*nu);

%% 4. FUERZAS Y MOMENTOS DE CONTROL

delta_r_sat = min(max(delta_r, -delta_max), delta_max);
delta_s_sat = min(max(delta_s, -delta_max), delta_max);

delta = [delta_r_sat;
         delta_s_sat];

tau_fins = u^2*(B_fins*delta);

%% 5. HIDROSTATICA

phi   = eta(4);
theta = eta(5);

g_eta = [(W-B_hydro)*sin(theta);

         -(W-B_hydro)*cos(theta)*sin(phi);

         -(W-B_hydro)*cos(theta)*cos(phi);

         -yg*W*cos(theta)*cos(phi) ...
         +zg*W*cos(theta)*sin(phi);

          zg*W*sin(theta) ...
         +xg*W*cos(theta)*cos(phi);

         -xg*W*cos(theta)*sin(phi) ...
         -yg*W*sin(theta)];

%% 6. ECUACION DINAMICA

nu_dot = M \ (tau_lift + tau_drag + tau_fins ...
               + tau_prop - C*nu - g_eta);

end