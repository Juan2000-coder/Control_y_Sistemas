### Coeficientes axiales, de roll y de lift del cuerpo (*Body Lift*)

#### 1. Drag axial ($X_{u|u|}$)

$$
X_{u|u|} = -\frac{1}{2}\rho c_{\mathrm{d}} A_f
$$

con:
* $\rho = 1030\ \mathrm{kg/m^3}$
* $c_{\mathrm{d}} = 0.27$
* $A_f = 2.85 \times 10^{-2}\ \mathrm{m^2}$

*Nota sobre $c_{\mathrm{d}}$:* el valor $0.2510$ del md anterior era un error: es el coeficiente $\beta$ de Blevins para $l/d=7$, no un $c_d$. El texto de la tesis de Prestero usa el valor medido en ensayo ($\approx 0.27$). Ojo: el $X_{u|u|}=-1.62$ que aparece en sus tablas corresponde a $c_d \approx 0.11$ (ver $-1.62 / (\tfrac12 \rho A_f)$). Definir cuál usar.

---

#### 2. Masa añadida axial ($a_{11}$) y en roll ($a_{44}$)

* **Masa añadida axial ($X_{\dot{u}}$):**

$$
X_{\dot{u}} = -a_{11} = -\frac{4\beta\rho\pi}{3}\left(\frac{d}{2}\right)^3
$$

con:
* $\beta = 0.2510$ (Blevins, elipsoide con $l/d = 7.0$)
* $d = 1.91 \times 10^{-1}\ \mathrm{m}$

*Nota:* para $l/d = 7.0$ la tabla da $\alpha = 0.03585$ y $\beta = 0.2510$, con $\beta = \alpha\,(l/d)$. La forma con $(d/2)^3$ usa $\beta$; la forma con $\tfrac{l}{2}\left(\tfrac{d}{2}\right)^2$ usa $\alpha$. El md anterior tenía $\beta = 0.03585$ (era $\alpha$). Resultado: $X_{\dot u} \approx -0.943\ \mathrm{kg}$.

* **Masa añadida en roll ($K_{\dot{p}}$):**

$$
K_{\dot{p}} = -a_{44} = -\int_{x_{f}}^{x_{f2}} \frac{2}{\pi}\rho a^4\,\mathrm{d}x
$$

con:
* $a = 0.131\ \mathrm{m}$ (altura efectiva de aleta, de acuerdo a dibujo del paper)
* $x_{f} = -6.85 \times 10^{-1}\ \mathrm{m}$
* $x_{f2} = -6.11 \times 10^{-1}\ \mathrm{m}$

*Nota:* se usan $x_f$, $x_{f2}$ (límites de la sección de aletas) en lugar de $x_{\mathrm{fin}}$, que en las otras ecuaciones es el brazo de momento de las aletas ($-0.638\ \mathrm{m}$). Con $a = 0.1172\ \mathrm{m}$ el resultado es $K_{\dot p} \approx -9.2\times10^{-3}$; la tabla de la tesis reporta $-1.41\times10^{-2}$, que requeriría $a \approx 0.131\ \mathrm{m}$ (si ese valor es el no ajustado).

---

#### 3. Coeficientes de lift del cuerpo (*Body Lift*)

Pendiente de sustentación del casco en grados y conversión a radianes:

$$
c_{yd\beta}^{\circ} = \left(\frac{l}{d}\right) c_{y\beta}^{\circ}
$$

$$
c_{yd\beta} = c_{yd\beta}^{\circ}\left(\frac{180}{\pi}\right)
$$

con:
* $c_{y\beta}^{\circ} = 0.003$ (por grado, válido para $6.7 \le l/d \le 10$)
* $l = 1.33\ \mathrm{m}$
* $d = 1.91 \times 10^{-1}\ \mathrm{m}$

* **Fuerzas de lift del cuerpo ($Y_{uv,l}, Z_{uw,l}$):**

$$
Y_{uv,l} = Z_{uw,l} = -\frac{1}{2}\rho d^2 c_{yd\beta}
$$

*(Equivalente: $-\tfrac12\rho\,(l\,d)\,c_{y\beta}^{\circ}\,\tfrac{180}{\pi}$; el área en planta $\approx l\,d$ queda embebida en el factor $l/d$.)*

* **Momentos de lift del cuerpo ($M_{uw,l}, N_{uv,l}$):**

$$
M_{uw,l} = -N_{uv,l} = -x_{\mathrm{cp}}\,Z_{uw,l} = +\frac{1}{2}\rho d^2 c_{yd\beta}\, x_{\mathrm{cp}}
$$

*Nota de signo:* el md anterior tenía $-\tfrac12\rho d^2 c_{yd\beta}x_{cp}$. Con $M = -xZ$ y $x_{cp}<0$, $M_{uw,l}<0$ (proa hacia abajo, efecto veleta estabilizante), que además es consistente con las tablas del paper ($M_{uw}\approx 24.0$ total, con Munk $\approx +34.6$ y aletas $\approx -6.15$ implican body lift $\approx -4.4$, sujeto a que el OCR de la tesis sea correcto).

con:
* $x_{\mathrm{cp}} = -0.254\ \mathrm{m}$

*Nota sobre $x_{\mathrm{cp}}$:* el método del paper (centro de presión a $0.65\,l$ desde la proa) da $x_{b2} - 0.65\,l = 0.610 - 0.65\cdot1.33 = -0.254\ \mathrm{m}$. El valor $-0.321\ \mathrm{m}$ corresponde a $0.70\,l$. Verificar la fuente.

*Nota sobre la fórmula:* Acá es donde los autores dicen que probaron métodos empíricos basados en datos y uno teórico, pero había mucha variabilidad entonces eligieron Hoerner poque parecía mas trusty.
