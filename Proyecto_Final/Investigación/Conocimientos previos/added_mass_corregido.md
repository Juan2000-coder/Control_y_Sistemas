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
* $a_{\mathrm{fin}} = 1.29 \times 10^{-1}\ \mathrm{m}$ **(placeholder)**.

*Nota sobre $a_{\mathrm{fin}}$:* el paper reporta $5.14\ \mathrm{m}$, valor físicamente imposible (el vehículo mide $1.33\ \mathrm{m}$) e inconsistente con los coeficientes de su propia tabla: con $5.14\ \mathrm{m}$ la fórmula da $Y_{\dot v}\approx -6358\ \mathrm{kg}$ contra los $-35.5\ \mathrm{kg}$ reportados. Con $a_{\mathrm{fin}} \approx 0.129\ \mathrm{m}$ se reproducen $Y_{\dot v}$, $M_{\dot w}$ y $M_{\dot q}$ del paper dentro de ~1 % (ajuste hacia atrás, no confirmación). Reemplazar si se obtiene el valor real de la geometría de la aleta. Para la masa añadida en roll el paper usa un promedio distinto, $0.1172\ \mathrm{m}$. En la imagen de inicio del paper en donde muestran mas o menos la geometría del vehículo se puede ver que hay una cota de 13.1 cm. Esa es la que usamos al final y se reproducen bien lso resultados.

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

---

### Geometría del casco (Perfil de Myring) y puntos de quiebre

Se utiliza exactamente la misma función $R(x) = r(\Xi(x))$ con $\Xi(x) = x_{b2} - x$ ($\Xi$ medido desde la punta real del casco):

* **Sección de proa (Nariz)** para $\Xi \in [0,\, a - a_{\mathrm{offset}}]$:
$$
r(\Xi) = \frac{1}{2}d \left[ 1 - \left( \frac{\Xi + a_{\mathrm{offset}} - a}{a} \right)^2 \right]^{\frac{1}{n}}
$$

* **Sección central (Cilíndrica)** para $\Xi \in [a - a_{\mathrm{offset}},\, l_f]$:
$$
r(\Xi) = \frac{1}{2}d
$$

* **Sección de popa (Cola)** para $\Xi \in [l_f,\, l]$:
$$
r(\Xi) = \frac{1}{2}d - \left[ \frac{3d}{2c^2} - \frac{\tan\theta}{c} \right] (\Xi - l_f)^2 + \left[ \frac{d}{c^3} - \frac{\tan\theta}{c^2} \right] (\Xi - l_f)^3
$$

($\theta$ es el semiángulo de la cola: pendiente $-\tan\theta$ respecto al eje en la cola proyectada.)

#### Puntos de partición recomendados para integración numérica
Dado que las aletas están ubicadas dentro de la sección de cola ($[x_f, x_{f2}] \subset [x_t, x_{t2}]$), los puntos de quiebre ordenados de popa a proa para integrar sin discontinuidades son:

$$
x_{\mathrm{brk}} = [\,x_t,\; x_f,\; x_{f2},\; x_{t2},\; x_b,\; x_{b2}\,]
$$

---

### Parámetros geométricos y límites (STD REMUS)

| Parámetro | Valor | Unidades | Descripción |
| :--- | :---: | :---: | :--- |
| $a$ | $1.91 \times 10^{-1}$ | $\mathrm{m}$ | Nose Length |
| $a_{\mathrm{offset}}$ | $1.65 \times 10^{-2}$ | $\mathrm{m}$ | Nose Offset |
| $b$ | $6.54 \times 10^{-1}$ | $\mathrm{m}$ | Midbody Length |
| $c$ | $5.41 \times 10^{-1}$ | $\mathrm{m}$ | Tail Length |
| $c_{\mathrm{offset}}$ | $3.68 \times 10^{-2}$ | $\mathrm{m}$ | Tail Offset |
| $n$ | $2.00$ | $\mathrm{n/a}$ | Exponential Coefficient |
| $\theta$ | $4.36 \times 10^{-1}$ | $\mathrm{rad}$ | Tail Angle (semiángulo) |
| $d$ | $1.91 \times 10^{-1}$ | $\mathrm{m}$ | Maximum Hull Diameter |
| $l_f$ | $8.28 \times 10^{-1}$ | $\mathrm{m}$ | Vehicle Forward Length |
| $l$ | $1.33 \times 10^{0}$ | $\mathrm{m}$ | Vehicle Total Length |
| $x_t$ | $-7.21 \times 10^{-1}$ | $\mathrm{m}$ | Aft End of Tail Section |
| $x_{t2}$ | $-2.18 \times 10^{-1}$ | $\mathrm{m}$ | Forward End of Tail Section |
| $x_f$ | $-6.85 \times 10^{-1}$ | $\mathrm{m}$ | Aft End of Fin Section |
| $x_{f2}$ | $-6.11 \times 10^{-1}$ | $\mathrm{m}$ | Forward End of Fin Section |
| $x_b$ | $+4.37 \times 10^{-1}$ | $\mathrm{m}$ | Aft End of Bow Section |
| $x_{b2}$ | $+6.10 \times 10^{-1}$ | $\mathrm{m}$ | Forward End of Bow Section |
