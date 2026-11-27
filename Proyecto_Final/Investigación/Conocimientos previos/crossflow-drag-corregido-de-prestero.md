### Coeficientes de drag cruzado y rotacional
$$
Y_{v|v|} = -\frac{1}{2}\rho c_{\mathrm{dc}} \int_{x_t}^{x_{b2}} 2R(x)\,\mathrm{d}x - 2 \cdot \left(\frac{1}{2}\rho S_{\mathrm{fin}} c_{\mathrm{df}}\right)
$$

$$
M_{w|w|} = -N_{v|v|} = \frac{1}{2}\rho c_{\mathrm{dc}} \int_{x_t}^{x_{b2}} 2x R(x)\,\mathrm{d}x + 2x_{\mathrm{fin}} \cdot \left(\frac{1}{2}\rho S_{\mathrm{fin}} c_{\mathrm{df}}\right)
$$

$$
Y_{r|r|} = -Z_{q|q|} = -\frac{1}{2}\rho c_{\mathrm{dc}} \int_{x_t}^{x_{b2}} 2x|x| R(x)\,\mathrm{d}x - 2x_{\mathrm{fin}} |x_{\mathrm{fin}}| \cdot \left(\frac{1}{2}\rho S_{\mathrm{fin}} c_{\mathrm{df}}\right)
$$

$$
M_{q|q|} = N_{r|r|} = -\frac{1}{2}\rho c_{\mathrm{dc}} \int_{x_t}^{x_{b2}} 2|x|^3 R(x)\,\mathrm{d}x - 2|x_{\mathrm{fin}}|^3 \cdot \left(\frac{1}{2}\rho S_{\mathrm{fin}} c_{\mathrm{df}}\right)
$$

con los coeficientes de arrastre:
* $c_{\mathrm{dc}} = 1.1$
* $c_{\mathrm{df}} = 0.558$
* $S_{\mathrm{fin}} = 6.65\times10^{-3}\ \mathrm{m^2}$ (área en planta de **una** aleta)
* $x_{\mathrm{fin}} = x_{\mathrm{finpost}} = -6.38 \times 10^{-1}\ \mathrm{m}$ (centro de momento respecto a OB de la aleta)

---

### Geometría del casco (Perfil de Myring)

El radio del casco $r(\Xi)$ se define en función de la coordenada axial $\Xi$, medida desde la **punta real (recortada)** del casco hacia la cola (positivo de proa a popa). El diagrama del paper la ubica en la punta proyectada, pero es un error del diagrama: los números de las tablas solo cierran con origen en la punta real.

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

($\theta$ es el semiángulo: pendiente $-\tan\theta$ respecto al eje en la cola proyectada.)

#### Relación de coordenadas ($\Xi \leftrightarrow x$)
La integral está en el sistema del cuerpo $x$ (positivo hacia proa, origen en el centro de flotabilidad $CB$) y $r(\Xi)$ está en el sistema de Myring $\Xi$ (positivo hacia popa, origen en la punta real). La relación es:

$$
\Xi(x) = x_{b2} - x \quad \Longrightarrow \quad R(x) = r(\Xi(x))
$$

Descomponiendo la integral por tramos según los límites de integración en $x$:

$$
\int_{x_t}^{x_{b2}} 2R(x)\,\mathrm{d}x = \int_{x_t}^{x_{t2}} 2R_{\mathrm{cola}}(x)\,\mathrm{d}x + \int_{x_{t2}}^{x_b} d\,\mathrm{d}x + \int_{x_b}^{x_{b2}} 2R_{\mathrm{nariz}}(x)\,\mathrm{d}x
$$

---

### Parámetros del vehículo (STD REMUS)

#### Parámetros geométricos de Myring

| Parámetro | Valor | Unidades | Descripción |
| :--- | :---: | :---: | :--- |
| $a$ | $1.91 \times 10^{-1}$ | $\mathrm{m}$ | Nose Length |
| $a_{\mathrm{offset}}$ | $1.65 \times 10^{-2}$ | $\mathrm{m}$ | Nose Offset |
| $b$ | $6.54 \times 10^{-1}$ | $\mathrm{m}$ | Midbody Length |
| $c$ | $5.41 \times 10^{-1}$ | $\mathrm{m}$ | Tail Length |
| $c_{\mathrm{offset}}$ | $3.68 \times 10^{-2}$ | $\mathrm{m}$ | Tail Offset |
| $n$ | $2.00$ | $\mathrm{n/a}$ | Exponential Coefficient |
| $\theta$ | $4.36 \times 10^{-1}$ | $\mathrm{rad}$ | Included Tail Angle |
| $d$ | $1.91 \times 10^{-1}$ | $\mathrm{m}$ | Maximum Hull Diameter |
| $l_f$ | $8.28 \times 10^{-1}$ | $\mathrm{m}$ | Vehicle Forward Length |
| $l$ | $1.33 \times 10^{0}$ | $\mathrm{m}$ | Vehicle Total Length |

#### Coordenadas del casco para límites de integración

| Parámetro | Valor | Unidades | Descripción |
| :--- | :---: | :---: | :--- |
| $x_t$ | $-7.21 \times 10^{-1}$ | $\mathrm{m}$ | Aft End of Tail Section |
| $x_{t2}$ | $-2.18 \times 10^{-1}$ | $\mathrm{m}$ | Forward End of Tail Section |
| $x_f$ | $-6.85 \times 10^{-1}$ | $\mathrm{m}$ | Aft End of Fin Section |
| $x_{f2}$ | $-6.11 \times 10^{-1}$ | $\mathrm{m}$ | Forward End of Fin Section |
| $x_b$ | $+4.37 \times 10^{-1}$ | $\mathrm{m}$ | Aft End of Bow Section |
| $x_{b2}$ | $+6.10 \times 10^{-1}$ | $\mathrm{m}$ | Forward End of Bow Section |
