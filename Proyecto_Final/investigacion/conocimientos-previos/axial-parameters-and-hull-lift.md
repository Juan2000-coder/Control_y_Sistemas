### Coeficientes axiales, de roll y de lift del cuerpo (*Body Lift*)

#### 1. Drag axial ($X_{u|u|}$)

$$
X_{u|u|} = -\frac{1}{2}\rho c_{\mathrm{d}} A_f
$$

con:
* $\rho = 1030\ \mathrm{kg/m^3}$
* $c_{\mathrm{d}} = 0.267$
* $A_f = 2.85 \times 10^{-2}\ \mathrm{m^2}$

---

#### 2. Masa añadida axial ($a_{11}$) y en roll ($a_{44}$)

* **Masa añadida axial ($X_{\dot{u}}$):**

$$
X_{\dot{u}} = -a_{11} = -\frac{4\beta\rho\pi}{3}\left(\frac{d}{2}\right)^3
$$

con:
* $\beta = 0.2510$ (Blevins, elipsoide con $l/d = 7.0$)

*Nota:* para $l/d = 7.0$ la tabla da $\alpha = 0.03585$ y $\beta = 0.2510$, con $\beta = \alpha\,(l/d)$. La forma con $(d/2)^3$ usa $\beta$; la forma con $\tfrac{l}{2}\left(\tfrac{d}{2}\right)^2$ usa $\alpha$. El md anterior tenía $\beta = 0.03585$ (era $\alpha$). Resultado: $X_{\dot u} \approx -0.943\ \mathrm{kg}$.

* **Masa añadida en roll ($K_{\dot{p}}$):**

$$
K_{\dot{p}} = -a_{44} = -\int_{x_{f}}^{x_{f2}} \frac{2}{\pi}\rho a^4\,\mathrm{d}x
$$

* $a = 0.131\ \mathrm{m}$ (altura efectiva de aleta, de acuerdo a dibujo del paper)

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

*Nota sobre $x_{\mathrm{cp}}$:* el método del paper (centro de presión a $0.65\,l$ desde la proa) da $x_{b2} - 0.65\,l = 0.610 - 0.65\cdot1.33 = -0.254\ \mathrm{m}$.

*Nota sobre la fórmula:* Acá es donde los autores dicen que probaron métodos empíricos basados en datos y uno teórico, pero había mucha variabilidad entonces eligieron Hoerner poque parecía mas trusty.
