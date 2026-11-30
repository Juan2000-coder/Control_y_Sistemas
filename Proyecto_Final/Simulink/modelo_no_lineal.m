%% INIT_REMUS_MODEL
% Basado en el paper de Prestero para el Remus AUV
% Verification of a Six-Degree of Freedom Simulation Model for the
% REMUS Autonomous Underwater Vehicle by Timothy Prestero


%% CONVENCIONES:
% nu  = [u v w p q r]'              - velocidad generalizada
% eta = [x y z phi theta psi]'   - posición/angulos de Euler

% Ejes cuerpo:
% X: adelante (dirección del eje longitudinal del cuerpo)
% Y: derecha (Z vectorial X)
% Z: abajo

% Origen: Centro de flotación (CB: center of buoyancy)

%% 1. CONSTANTES FÍSICAS

rho = 1030;             % Densidad del agua [kg/m^3] - Tabla A.1 del paper
g0  = 9.81;              % Gravedad [m/s^2]

%% 2. PARAMETROS AGREGADOS DEL VEHICULO

W            = 299;             % Peso medido [N]
By           = 308;             % Empuje medido [N]
m            = W/g0;           % Masa [kg]

u0           = 1.51;             % Velocidad de referencia [m/s]

%% 3. POSICION DEL CENTRO DE GRAVEDAD

% CG respecto al CB
xg = 0;
yg = 0;
zg = 19.6e-3;           % [m]

%% 4. MOMENTOS DE INERCIA
% Estos se determinan a partir de la lista de pesos, y eso puede producir
% cambios en la posición del centro de gravedad que a su vez produce
% cambios en los momentos de inercia y en los productos de inercia. Ellos
% no lo toman en cuenta. Nosotros tampoco lo vamos a hacer pero en cambio
% lo que vamos a hacer es hacer un estudio de la robustez del controlador
% modificando los parámetros del modelo no lineal en cierto rango, incluso
% agregando productos de inercia no nulos para ver cómo se comporta el
% controlador.

% Valores del REMUS
Ixx = 1.77e-1;         % [kg m^2]
Iyy = 3.45;             % [kg m^2]
Izz = 3.45;             % [kg m^2]

% Productos de inercia

Ixy = 0;
Ixz = 0;
Iyz = 0;

%% 5. MATRIZ DE MASA DE CUERPO RIGIDO

M_RB = [ m,               0,           0,           0,       m*zg,    -m*yg;
                0,              m,           0,    -m*zg,             0,     m*xg;
                0,               0,          m,     m*yg,      -m*xg,           0;
                0,         -m*zg,    m*yg,         Ixx,          Ixy,        Ixz;
           m*zg,                0,   -m*xg,        Ixy,          Iyy,        Iyz;
          -m*yg,         m*xg,           0,        Ixz,          Iyz,        Izz ];

%% 6. MATRIZ DE MASA AÑADIDA

% Derivadas de fuerza/momento respecto de aceleraciones.
% Orden: [X Y Z K M N] x [u v w p q r]

% Matriz de masa añadida
% M11: [kg]
% M22: [kg.m^2 ]
% kg.m en M21 y en M12

% La masa añadida en la dirección axial viene de la aproximación a un
% elipsoide mientras que los coeficientes de masa añadida en las
% demás direcciones vienen dadas por integración utilizando strip theory
% considerando la ecuación polar del hull del auv.

% Eventualmente para un vehículo a desarrollar se pueden utiilizar
% herramientas de software que calculan la masa añadida mediante el BEM,
% que es el Boundary Element Method. NemoH, Captayne, hay otras
% herramientas de python, etc.

% Aca pongo los coeficientes que yo obtuve a partir de las verificación de
% las fórmulas del paper utilizando parámetros razonables en lugar de las
% del paper porque ellos tienen varias inconsistencias. Aplico también el
% factor de 5 en K_pdot que ellos determinan de forma experimental

M_A = - [-9.43e-1,        0,           0,               0,            0,             0;
                 0,         -35.9,           0,               0,            0,         1.98;
                 0,              0,       -35.9,              0,       -1.98,             0;
                 0,              0,            0,      -7.15e-2,           0,             0;
                 0,              0,       -1.98,               0,      -4.92,             0;
                 0,          1.98,            0,               0,            0,        -4.92];

%% 7. MATRIZ DE MASA TOTAL

M = M_RB + M_A;

%% 8. COEFICIENTES DE DRAG CUADRATICO
% Matriz de coeficientes de arrastre cuadrático

% Los coeficientes de drag se obtienen mediante strip theory al igual que
% los elementos de la matriz de masa añadida. Ese método, para la masa
% añadida funciona bien porque supone flujo potencial. Sin embargo el drag
% no es proprio del flujo potencial, con lo cual no es estrictamente
% correcto suponerlo implicitamente al usar la strip theory. Así, los
% coeficientes de drag tengran errores, pero es el costo a pagar por no
% usar el CFD.

% Unidades de las submatrices de Dq:
% D11: [kg/m]
% D12: [kg*m]
% D21: [kg]
% D22: [kg*m]

% Debido a las inconsistencias del paper. Aunque el método de strip no sea
% muy exacto para el cálculo de crossflow drag, voy a utilizar los valores
% que yo obtuve por verificación de las fórmulas del paper. Voy a aplicar
% los factores de corrección para Y_|v|v y Z|w|w de 10. También voy a
% aplicar los factores de corrección N_|r|r y de M_|q|q pero 10 ambos, no
% asimétricos porque no me parece razonable que sean distintos entre sí.

% También el coeficiente de drag en la dirección axial lo calculo en base
% al coeficiente de 0.27 que determinaron de forma experimental en lugar de
% usar el 0.11, que ellos dicen que van a usar pero al final no lo ponen en
% el resultado.

% Acá también el drag en el roll lo sacamos de la tabla al final del paper
% que sí tiene aplicado el factor de corrección de 100 que dicen que van a
% aplicar en base a los ensayos en el tow tank.
Dq = - [-3.96,           0,              0,            0,            0,                  0;
              0,    -1.32e2,              0,            0,             0,             3.10;
              0,             0,     -1.31e3,            0,        -3.10,                 0;
              0,             0,              0,  -1.30e-1,              0,                 0;
              0,             0,         -4.50,            0,        -84.2,                 0;
              0,        4.50,               0,             0,             0,          -84.2];
 % aca hay una insconsistencia en los térmimos de Yvv y Zww y entre Mqq y
 % Nrr. Los últimos dos deberían ser iguales y los primeros dos también
 % entre sí. Ahora los primeros dos los modifique para que queden iguales
 % pero no estaban así, hay que ver cuál es el que está bien.
          
 % No toman en cuenta el drag lineal, pero en el paper de HRC-AUV sí. Te
 % dan fórmulas para eso en el paper de HRC-AUV. Las podríamos ver para
 % poner luego esas matrices que faltan acá. Sobre todo para tener una
 % representación del drag a velocidades bajas.

%% 9. MATRICES DE COEFICIENTES DE LIFT
% L11: [kg/m]
% L12: [kg*m]
% L21: [kg]
% L22: [kg*m]

% Las aproximaciones de los coeficientes de lift para el cuerpo dependen de
% suposiciones de ángulo pequeño para el ángulo de ataque. Con lo cual el
% valor de los coeficientes calculados dejaría de tener validez para
% ángulos de ataque grandes (dados por la relación v/u y w/u). Las fórmulas
% tanto para la fuerza como para los momentos son empíricas provenientes de
% oun libro de Hoerner de Mecánica de los fluidos práctica.

% Contribución del cuerpo
L_body = - [0,          0,          0,  0, 0,       0;
               0,   -22.49,          0,  0, 0,       0;
               0,          0,   -22.49,  0, 0,       0;
               0,          0,           0,  0, 0,       0;
               0,          0,     -5.71,  0, 0,       0;
               0,      5.71,           0,  0, 0,       0];
% También el cálculo de los coeficientes de lift para las aletas dependen
% de suposiciones de ángulos de ataque pequeño.

% Contribución de las aletas
L_fin = [0,     0,       0, 0,       0,      0;
            0, -9.64,     0, 0,       0,  6.15;
            0,     0, -9.64, 0, -6.15,       0;
            0,     0,       0, 0,      0,       0;
            0,     0, -6.15,  0, -3.93,       0;
            0,  6.15,     0,  0,       0, -3.93];

%% 10. MATRIZ DE LIFT TOTAL

% Se suman las contribuciones del cuerpo y de las aletas.
% Los términos de masa añadida ya están incluidos en C(M,nu).

L = L_body + L_fin;

%% 12. COEFICIENTES DE CONTROL DE ALETAS

% Orden de entradas: [delta_r; delta_s]
% delta_r:  timon de direccion (rudders)
% delta_s: planos de profundidad (sterns)

B_fins = [    0,          0;
              9.64,          0;
                  0,     -9.64;
                  0,           0;
                  0,     -6.15;
             -6.15,          0];

%% 13. LIMITES DE DEFLEXION

delta_max = deg2rad(13.6);

%% 14. ENTRADA DE PROPULSION
% Lo modelan como fuentes constantes de fuerza y torque. Esto vale para
% funcionamiento a una sola velocidad constante en estado permanante. Sin
% embargo luego pienso complejizar un poco este modelo para que captura
% mejor la dinámica de los propulsores. El modelo mas completo parece ser
% el de Yoegners que ellos mismos citan en el paper. Pero requiere de hacer
% varias asumptions. Ese modelo mas completo es un modelo de dos estados
% que considera la dinámica del propulsor mas la dinámica de la masa de
% agua que mueve (tarda en moverse). El efecto neto es el de un filtro
% pasa-bajos de segundo orden con polos modulados por las rpms del
% propulsor y que además tiene un cero de fase mínima. A rpms bajas el
% filtro es mas lento que a rpms altas.

% A nprop = 1500 rpm el vehículo se mueve a 1.51 m/s y tiene una desviación
% permanente en roll de -5.3°. Entonces se asume que el thrust del
% propeller coincide con el drag axial, de ahí se obtiene Xprop. Se supone
% que el torque hidrostático que se produce por la desviación en roll
% compensa el torque de la hélice y de ahí sale Kprop.

Xprop     = 3.86;          %  [N]
Kprop     = 5.43e-1;     %  [N.m]
nprop     = 1500;         %  [rpm]
tau_prop = [Xprop; 0; 0; Kprop; 0; 0]; % Vector de entrada del propulsor.

%% 15. CONDICIONES INICIALES

eta0 = zeros(6,1);

nu0 = [u0; 0; 0; 0; 0; 0];

delta_r0  = 0;
delta_s0 = 0;

%% 16. COMPROBACIONES BASICAS

assert(isequal(size(M), [6 6]));
assert(isequal(size(L), [6 6]));
assert(isequal(size(B_fins), [6 2]));

% M debe ser simetrica para la formulacion general de Coriolis.
assert(norm(M-M.', 'fro') < 1e-10);