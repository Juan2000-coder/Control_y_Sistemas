%% Masa anadida crossflow - REMUS (strip theory)
clear; clc;

%% Constantes
rho = 1030;      % kg/m^3

% PLACEHOLDER: altura maxima de aleta sobre el eje. Verificar con el paper.
% Ellos dicen que usan un valor que nada que ver. Al ver el gráfico del
% inicio del paper de ahí hay que sacar el dato que es ete de 13.1 cm
afin = 0.131;  % m

%% Myring
P.a    = 1.91e-1;  P.aoff = 1.65e-2;  P.n  = 2.00;
P.c    = 5.41e-1;  P.th   = 4.36e-1;  P.d  = 1.91e-1;
P.lf   = 8.28e-1;  P.l    = 1.33;

%% Limites (x, + hacia proa, origen en CB)
xt  = -7.21e-1;  xt2 = -2.18e-1;
xf  = -6.85e-1;  xf2 = -6.11e-1;
xb  =  4.37e-1;  xb2 =  6.10e-1;

%% Perfil R(x), Xi = xb2 - x (origen de Xi en la punta real)
R = @(x) myring(xb2 - x, P);

%% Masa anadida por unidad de longitud
ma  = @(x) pi*rho*R(x).^2;                                  % casco
maf = @(x) pi*rho*(afin^2 - R(x).^2 + R(x).^4/afin^2);      % casco + aletas

%% Integrales por tramos
% casco sin aletas: [xt,xf], [xf2,xt2], [xt2,xb], [xb,xb2]
% seccion con aletas: [xf,xf2]
segHull = [xt xf; xf2 xt2; xt2 xb; xb xb2];
segFin  = [xf xf2];

I0 = 0; I1 = 0; I2 = 0;   % int m, int x m, int x^2 m
for k = 1:size(segHull,1)
    lo = segHull(k,1); hi = segHull(k,2);
    I0 = I0 + integral(@(x) ma(x),        lo, hi);
    I1 = I1 + integral(@(x) x.*ma(x),     lo, hi);
    I2 = I2 + integral(@(x) x.^2.*ma(x),  lo, hi);
end
I0 = I0 + integral(@(x) maf(x),        segFin(1), segFin(2));
I1 = I1 + integral(@(x) x.*maf(x),     segFin(1), segFin(2));
I2 = I2 + integral(@(x) x.^2.*maf(x),  segFin(1), segFin(2));

%% Coeficientes (convencion RHS de Prestero)
Yvd = -I0;   Zwd = Yvd;
Mwd =  I1;   Zqd = Mwd;
Nvd = -Mwd;  Yrd = Nvd;
Mqd = -I2;   Nrd = Mqd;

%% Entradas de la matriz M_A (LHS)
a22 = -Yvd;  a33 = -Zwd;
a55 = -Mqd;  a66 = -Nrd;
a26 =  Mwd;  a35 = -Mwd;

%% Salida
fprintf('Y_vdot = Z_wdot = %10.4f\n', Yvd);
fprintf('M_wdot = Z_qdot = %10.4f\n', Mwd);
fprintf('N_vdot = Y_rdot = %10.4f\n', Nvd);
fprintf('M_qdot = N_rdot = %10.4f\n', Mqd);
fprintf('a22=a33=%.4f | a55=a66=%.4f | a26=%.4f | a35=%.4f\n', a22, a55, a26, a35);

%% Funcion local: radio de Myring
function r = myring(Xi, P)
    r = zeros(size(Xi));
    nose = Xi >= 0 & Xi < P.a - P.aoff;
    cyl  = Xi >= P.a - P.aoff & Xi < P.lf;
    tail = Xi >= P.lf & Xi <= P.l;

    q = (Xi(nose) + P.aoff - P.a)/P.a;
    r(nose) = 0.5*P.d*max(1 - q.^2, 0).^(1/P.n);

    r(cyl) = 0.5*P.d;

    s = Xi(tail) - P.lf;
    r(tail) = 0.5*P.d ...
        - (3*P.d/(2*P.c^2) - tan(P.th)/P.c)*s.^2 ...
        + (P.d/P.c^3 - tan(P.th)/P.c^2)*s.^3;
end
