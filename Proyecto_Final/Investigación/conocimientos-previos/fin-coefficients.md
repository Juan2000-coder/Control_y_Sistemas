# Coeficientes de lift de las aletas (*Fins*) y superficies de control

Para una aleta:

$$
AR_{\mathrm{fin}}=\frac{b_{\mathrm{fin}}^2}{S_{\mathrm{fin}}}
$$

La pendiente de lift utilizada es:

$$
C_{L\alpha}=\frac{\mathrm{d}C_L}{\mathrm{d}\alpha}
=\left[\frac{1}{2\bar{a}\pi}+\frac{1}{\pi AR_e}\right]^{-1}
$$

La expresión supone un factor de eficiencia de envergadura igual a uno, tal como está escrita.


## Cinemática local y ángulos de ataque efectivos

Las velocidades lineales locales en el centro de presión de las aletas $(x_{\mathrm{fin}},y_{\mathrm{fin}},z_{\mathrm{fin}})$ son:

$$
\begin{aligned}
u_{\mathrm{fin}} &= u+z_{\mathrm{fin}}q-y_{\mathrm{fin}}r \\
v_{\mathrm{fin}} &= v+x_{\mathrm{fin}}r-z_{\mathrm{fin}}p \\
w_{\mathrm{fin}} &= w+y_{\mathrm{fin}}p-x_{\mathrm{fin}}q
\end{aligned}
$$

Los ángulos de flujo inducido en el timón (*rudder*) y el elevador (*stern plane*) son:

$$
\begin{aligned}
\beta_{re} &= \arctan\left(\frac{v_{\mathrm{fin}}}{u_{\mathrm{fin}}}\right)
\approx \frac{v_{\mathrm{fin}}}{u_{\mathrm{fin}}}
\approx \frac{v+x_{\mathrm{fin}}r}{u} \\
\beta_{se} &= \arctan\left(\frac{w_{\mathrm{fin}}}{u_{\mathrm{fin}}}\right)
\approx \frac{w_{\mathrm{fin}}}{u_{\mathrm{fin}}}
\approx \frac{w-x_{\mathrm{fin}}q}{u}
\end{aligned}
$$

En las últimas aproximaciones se considera $u_{\mathrm{fin}}\approx u$ (se desprecian $z_{\mathrm{fin}}q$ e $y_{\mathrm{fin}}r$) y se toma $z_{\mathrm{fin}}\approx0$ para el par del timón y $y_{\mathrm{fin}}\approx0$ para el par del elevador. Si se modela una aleta fuera de esos planos, deben conservarse los términos completos.

Las deflexiones efectivas, con la convención de signos adoptada, son:

$$
\begin{aligned}
\delta_{re} &= \delta_r-\beta_{re} \\
\delta_{se} &= \delta_s+\beta_{se}
\end{aligned}
$$

Eso se mete después acá en $\delta_e$ para cada fin y considerando que $v_{\mathrm{e}}$ es la velocidad efectiva que luego de las simplificaciones es igual a $u$:
$$
L_{\mathrm{fin}} = \frac{1}{2}\rho c_L S_{\mathrm{fin}} \delta_e v_{\mathrm{e}}^2
$$

$$
M_{\mathrm{fin}} = x_{\mathrm{fin}} L_{\mathrm{fin}}
$$

Como son dos fins por cada dirección eso hay que multiplicarlo por 2.

## Coeficientes de lift y control de las aletas

Luego de multiplicar por dos y reordenando se puede llegar a estos coeficientes.

$$
A_{\mathrm{fin}}=\rho C_{L\alpha}S_{\mathrm{fin}}
$$

$$
\begin{aligned}
Y_{uu\delta_r} &= -Y_{uv,f}= A_{\mathrm{fin}} \\
Z_{uu\delta_s} &= Z_{uw,f}= -A_{\mathrm{fin}} \\
Y_{ur,f} &= -Z_{uq,f}= -A_{\mathrm{fin}}x_{\mathrm{fin}}\\
M_{uu\delta_s} &= M_{uw,f}= A_{\mathrm{fin}}x_{\mathrm{fin}} \\
N_{uu\delta_r} &= -N_{uv,f}= A_{\mathrm{fin}}x_{\mathrm{fin}} \\
M_{uq,f} &= N_{ur,f}= -A_{\mathrm{fin}}x_{\mathrm{fin}}^2
\end{aligned}
$$

## Parámetros

| Parámetro | Valor | Unidades | Descripción |
| :--- | :---: | :---: | :--- |
| $\rho$ | $1030$ | $\mathrm{kg/m^3}$ | Densidad del agua |
| $S_{\mathrm{fin}}$ | $6.65 \times 10^{-3}$ | $\mathrm{m^2}$ | Área en planta de una aleta |
| $b_{\mathrm{fin}}$ | $8.57 \times 10^{-2}$ | $\mathrm{m}$ | Envergadura (*span*) de una aleta |
| $x_{\mathrm{fin}}$ ($x_{\mathrm{finpost}}$) | $-6.38 \times 10^{-1}$ | $\mathrm{m}$ | Posición axial del centro de presión de las aletas |
| $\bar{a}$ | $0.9$ | $\mathrm{n/a}$ | Parámetro de pendiente de lift |
| $AR_{\mathrm{fin}}$ | $1.1044$ | $\mathrm{n/a}$ | Relación de aspecto geométrica |
| $AR_e$ | $2.2089$ | $\mathrm{n/a}$ | Relación de aspecto efectiva |
| $C_{L\alpha}$ | $3.1158$ | $\mathrm{rad^{-1}}$ | Pendiente de lift de la aleta |
