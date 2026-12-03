### Coeficientes de masa añadida transversal y rotacional (*Strip Theory*)

Las densidades lineales de masa añadida bidimensional (por unidad de longitud en $x$) se definen por tramos:

* **Secciones del casco sin aletas** ($x \in [x_t,\, x_f] \cup [x_{f2},\, x_{b2}]$):

$$
m_a(x) = \pi\rho R(x)^2
$$

* **Sección cruciforme con aletas** ($x \in [x_f,\, x_{f2}]$):

$$
m_{af}(x) = \pi\rho \left( a_{\mathrm{fin}}^2 - R(x)^2 + \frac{R(x)^4}{a_{\mathrm{fin}}^2} \right)
$$

con los parámetros físicos:
* $\rho = 1030\ \mathrm{kg/m^3}$
* $a_{\mathrm{fin}} = 13.1 \times 10^{-1}\ \mathrm{m}$.

*Nota sobre $a_{\mathrm{fin}}$:* el paper reporta $5.14\ \mathrm{m}$, valor físicamente imposible (el vehículo mide $1.33\ \mathrm{m}$) e inconsistente con los coeficientes de su propia tabla: con $5.14\ \mathrm{m}$ la fórmula da $Y_{\dot v}\approx -6358\ \mathrm{kg}$ contra los $-35.5\ \mathrm{kg}$ reportados. Con $a_{\mathrm{fin}} \approx 0.129\ \mathrm{m}$ se reproducen $Y_{\dot v}$, $M_{\dot w}$ y $M_{\dot q}$ del paper dentro de ~1 % (ajuste hacia atrás, no confirmación). En la imagen de inicio del paper en donde muestran mas o menos la geometría del vehículo se puede ver que hay una cota de 13.1 cm; esa es la que usamos al final.

*Hipótesis de la sección con aletas:* $a_{\mathrm{fin}}$ se toma constante en todo $[x_f,\, x_{f2}]$ (se desprecia el taper). La fórmula de $m_{af}$ no está derivada aquí; sólo se verificó que cumple los límites $R\to a_{\mathrm{fin}}$ (círculo, $\pi\rho a_{\mathrm{fin}}^2$) y $R\to 0$ (placa plana, $\pi\rho a_{\mathrm{fin}}^2$).

---

### Integrales de los coeficientes hidrodinámicos (Convención RHS de Prestero)

Definido el perfil de masa añadida por tramos $m(x)$ igual a $m_{af}(x)$ en $[x_f, x_{f2}]$ y $m_a(x)$ en el resto del casco $[x_t, x_{b2}]$:

* **Fuerzas transversales (Sway y Heave):**

$$
Y_{\dot{v}} = Z_{\dot{w}} = -a_{22} = -a_{33} = -\int_{x_t}^{x_f} m_a(x)\,\mathrm{d}x - \int_{x_f}^{x_{f2}} m_{af}(x)\,\mathrm{d}x - \int_{x_{f2}}^{x_{b2}} m_a(x)\,\mathrm{d}x
$$

* **Acoplamientos fuerza-rotación (Heave-Pitch y Sway-Yaw):**

$$
M_{\dot{w}} = Z_{\dot{q}} = -a_{35} = a_{26} = \int_{x_t}^{x_f} x\, m_a(x)\,\mathrm{d}x + \int_{x_f}^{x_{f2}} x\, m_{af}(x)\,\mathrm{d}x + \int_{x_{f2}}^{x_{b2}} x\, m_a(x)\,\mathrm{d}x
$$

*(Nota: la ecuación original de Prestero (4.20) tiene el primer término con `+` y los otros dos con `-`; la (9.15) del mismo documento tiene los tres con `-`. Ninguna es consistente con la derivación por strip theory, que da $M_{\dot w} = +\int x\,m(x)\,\mathrm{d}x$ con los tres términos `+`. Derivación: $w_{loc} = w - xq$, $\mathrm{d}Z = -m\,\dot w_{loc}\,\mathrm{d}x$, $M = -\int x\,\mathrm{d}Z$.)*

$$
N_{\dot{v}} = Y_{\dot{r}} = -a_{26} = a_{35} = -M_{\dot{w}}
$$

* **Momentos de inercia añadidos (Pitch y Yaw):**

$$
M_{\dot{q}} = N_{\dot{r}} = -a_{55} = -a_{66} = -\int_{x_t}^{x_f} x^2 m_a(x)\,\mathrm{d}x - \int_{x_f}^{x_{f2}} x^2 m_{af}(x)\,\mathrm{d}x - \int_{x_{f2}}^{x_{b2}} x^2 m_a(x)\,\mathrm{d}x
$$

---

### Equivalencia con la matriz $M_A$ (Convención LHS)

Los elementos de la matriz de masa añadida $M_A$ en la ecuación compacta $M\dot{\nu} + \dots = \dots$ se relacionan con los derivados hidrodinámicos mediante:

$$
a_{22} = a_{33} = -Y_{\dot{v}}, \qquad a_{55} = a_{66} = -M_{\dot{q}}, \qquad a_{26} = -a_{35} = M_{\dot{w}} = -N_{\dot{v}}
$$
