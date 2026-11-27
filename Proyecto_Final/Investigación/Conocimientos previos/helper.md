### Coeficientes de lift de las aletas (*Fins*) y superficies de control

#### 1. Pendiente de sustentación y relación de aspecto efectiva

$$
\mathrm{AR}_e = 2(\mathrm{AR}) = 2 \left( \frac{b_{\mathrm{fin}}^2}{S_{\mathrm{fin}}} \right)
$$

$$
c_{L\alpha} = \frac{\mathrm{d}c_l}{\mathrm{d}\alpha} = \left[ \frac{1}{2\bar{a}\pi} + \frac{1}{\pi(\mathrm{AR}_e)} \right]^{-1}
$$

con $\bar{a} = 0.9$ (indicado como $\bar{\alpha}$ en la ecuación).

---

#### 2. Cinemática local y ángulos de ataque efectivos

Velocidades lineales locales en el centro de presión de las aletas $(x_{\mathrm{fin}}, y_{\mathrm{fin}}, z_{\mathrm{fin}})$:

$$
\begin{aligned}
u_{\mathrm{fin}} &= u + z_{\mathrm{fin}}q - y_{\mathrm{fin}}r \\
v_{\mathrm{fin}} &= v + x_{\mathrm{fin}}r - z_{\mathrm{fin}}p \\
w_{\mathrm{fin}} &= w + y_{\mathrm{fin}}p - x_{\mathrm{fin}}q
\end{aligned}
$$

Ángulos de flujo inducido en timón (*rudder*, $\beta_{re}$) y elevador (*stern plane*, $\beta_{se}$):

$$
\begin{aligned}
\beta_{re} &= \frac{v_{\mathrm{fin}}}{u_{\mathrm{fin}}} \approx \frac{1}{u}(v + x_{\mathrm{fin}}r) \\
\beta_{se} &= \frac{w_{\mathrm{fin}}}{u_{\mathrm{fin}}} \approx \frac{1}{u}(w - x_{\mathrm{fin}}q)
\end{aligned}
$$

Ángulos de deflexión efectivos de las superficies de control:

$$
\begin{aligned}
\delta_{re} &= \delta_r - \beta_{re} \\
\delta_{se} &= \delta_s + \beta_{se}
\end{aligned}
$$

---

#### 3. Coeficientes de lift y control de las aletas

* **Fuerzas transversales y de control:**

$$
\begin{aligned}
Y_{uu\delta_r} &= -Y_{uv,f} = \rho c_{L\alpha} S_{\mathrm{fin}} \\
Z_{uu\delta_s} &= Z_{uw,f} = -\rho c_{L\alpha} S_{\mathrm{fin}} \\
Y_{ur,f} &= -Z_{uq,f} = -\rho c_{L\alpha} S_{\mathrm{fin}} x_{\mathrm{fin}}
\end{aligned}
$$

* **Momentos de lift, amortiguamiento rotacional y control:**

$$
\begin{aligned}
M_{uu\delta_s} &= M_{uw,f} = \rho c_{L\alpha} S_{\mathrm{fin}} x_{\mathrm{fin}} \\
N_{uu\delta_r} &= -N_{uv,f} = \rho c_{L\alpha} S_{\mathrm{fin}} x_{\mathrm{fin}} \\
M_{uq,f} &= N_{ur,f} = -\rho c_{L\alpha} S_{\mathrm{fin}} x_{\mathrm{fin}}^2
\end{aligned}
$$

con $\rho = 1030\ \mathrm{kg/m^3}$ y $x_{\mathrm{fin}} = x_{\mathrm{finpost}} = -6.38 \times 10^{-1}\ \mathrm{m}$.

---

### Parámetros de las aletas (STD REMUS)

| Parámetro | Valor | Unidades | Descripción |
| :--- | :---: | :---: | :--- |
| $S_{\mathrm{fin}}$ | $+6.65 \times 10^{-3}$ | $\mathrm{m^2}$ | Planform Area |
| $b_{\mathrm{fin}}$ | $+8.57 \times 10^{-2}$ | $\mathrm{m}$ | Span |
| $x_{\mathrm{finpost}}$ | $-6.38 \times 10^{-1}$ | $\mathrm{m}$ | Moment Arm wrt Vehicle Origin at CB |
| $\delta_{\max}$ | $+1.36 \times 10^{1}$ | $\mathrm{deg}$ | Maximum Fin Angle |
| $a_{\mathrm{fin}}$ | $+5.14 \times 10^{0}$ | $\mathrm{m}$ | Max Fin Height Above Centerline |
| $c_{\mathrm{mean}}$ | $+7.47 \times 10^{-2}$ | $\mathrm{m}$ | Mean Chord Length |
| $t$ | $+6.54 \times 10^{-1}$ | $\mathrm{n/a}$ | Fin Taper Ratio (Whicker-Felner) |
| $c_{\mathrm{df}}$ | $+5.58 \times 10^{-1}$ | $\mathrm{n/a}$ | Fin Crossflow Drag Coefficient |
| $\mathrm{AR}_e$ | $+2.21 \times 10^{0}$ | $\mathrm{n/a}$ | Effective Aspect Ratio |
| $\bar{a}$ | $+9.00 \times 10^{-1}$ | $\mathrm{n/a}$ | Lift Slope Parameter |
| $c_{L\alpha}$ | $+3.12 \times 10^{0}$ | $\mathrm{n/a}$ | Fin Lift Slope |
