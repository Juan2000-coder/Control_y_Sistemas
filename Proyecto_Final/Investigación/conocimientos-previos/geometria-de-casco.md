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