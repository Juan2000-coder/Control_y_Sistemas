%% Coeficientes de crossflow drag - REMUS (strip theory, Prestero)
clear; clc;

%% Constantes
rho = 1030;      % kg/m^3
cdc = 1.1;       % cd casco
cdf = 0.558;     % cd aleta
Sfin = 6.65e-3;  % m^2, area en planta de UNA aleta

% PLACEHOLDER: punto medio de la seccion de aletas. Corregir con valor del paper.
xfin = -0.638;   % m

%% Myring
P.a    = 1.91e-1;  P.aoff = 1.65e-2;  P.n  = 2.00;
P.c    = 5.41e-1;  P.th   = 4.36e-1;  P.d  = 1.91e-1;
P.lf   = 8.28e-1;  P.l    = 1.33;

%% Limites de integracion (x, + hacia proa, origen en CB)
xt  = -7.21e-1;  xt2 = -2.18e-1;
xb  =  4.37e-1;  xb2 =  6.10e-1;

%% Perfil R(x) = r(Xi(x)), Xi medido desde la punta real
% Xi(x) = xb2 - x
R = @(x) myring(xb2 - x, P);

%% Integrales (partidas en x = 0 por |x| no suave)
brk = [xt, xt2, 0, xb, xb2];
I1 = 0; I2 = 0; I3 = 0; I4 = 0;
for k = 1:numel(brk)-1
    lo = brk(k); hi = brk(k+1);
    I1 = I1 + integral(@(x) 2*R(x),               lo, hi);
    I2 = I2 + integral(@(x) 2*x.*R(x),            lo, hi);
    I3 = I3 + integral(@(x) 2*x.*abs(x).*R(x),    lo, hi);
    I4 = I4 + integral(@(x) 2*abs(x).^3.*R(x),    lo, hi);
end

%% Coeficientes
F = 0.5*rho*Sfin*cdf;   % termino de una aleta
K = 0.5*rho*cdc;

Yvv = -K*I1 - 2*F;
Mww =  K*I2 + 2*xfin*F;           % signo de aleta corregido (+)
Nvv = -Mww;
Yrr = -K*I3 - 2*xfin*abs(xfin)*F;
Zqq = -Yrr;
Mqq = -K*I4 - 2*abs(xfin)^3*F;
Nrr =  Mqq;

%% Salida
fprintf('Y_v|v|  = %10.4f\n', Yvv);
fprintf('Z_w|w|  = %10.4f  (= Y_v|v|)\n', Yvv);
fprintf('M_w|w|  = %10.4f\n', Mww);
fprintf('N_v|v|  = %10.4f\n', Nvv);
fprintf('Y_r|r|  = %10.4f\n', Yrr);
fprintf('Z_q|q|  = %10.4f\n', Zqq);
fprintf('M_q|q|  = %10.4f\n', Mqq);
fprintf('N_r|r|  = %10.4f\n', Nrr);

%% Funcion local: radio de Myring
function r = myring(Xi, P)
    r = zeros(size(Xi));
    nose = Xi >= 0 & Xi < P.a - P.aoff;
    cyl  = Xi >= P.a - P.aoff & Xi < P.lf;
    tail = Xi >= P.lf & Xi <= P.l;

    q = (Xi(nose) + P.aoff - P.a)/P.a;
    r(nose) = 0.5*P.d*(1 - q.^2).^(1/P.n);

    r(cyl) = 0.5*P.d;

    s = Xi(tail) - P.lf;
    r(tail) = 0.5*P.d ...
        - (3*P.d/(2*P.c^2) - tan(P.th)/P.c)*s.^2 ...
        + (P.d/P.c^3 - tan(P.th)/P.c^2)*s.^3;
end
