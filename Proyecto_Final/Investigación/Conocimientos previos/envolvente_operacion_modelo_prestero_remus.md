# Envolvente de operación para utilizar el modelo de Prestero en el REMUS 100

**Nota técnica de estudio**  
**Objetivo:** establecer condiciones de operación en las que las aproximaciones geométricas e hidrodinámicas de Prestero sean razonables, manteniendo sus ecuaciones y sin recurrir a CFD.

## 1. Criterio de operación propuesto

El modelo de Prestero se formuló y contrastó principalmente alrededor de la condición de crucero del REMUS. Para utilizarlo sin modificar sus expresiones, propongo comenzar con la siguiente envolvente:

| Magnitud | Criterio de trabajo propuesto |
|---|---:|
| Velocidad respecto del agua, `U` | **1.4–1.7 m/s**; referencia: **1.51–1.54 m/s** |
| Incidencia resultante del casco, `γ_b` | **≤ 5°** |
| Ángulo efectivo de cada par de aletas | **≤ 5°** |
| Diferencia entre ángulo exacto y aproximado de la aleta | **≤ 0.5°** |
| Diferencia relativa entre `u_fin` y `u` | **≤ 2 %** |

Estos límites son **criterios conservadores de ingeniería**, no límites experimentales certificados por Prestero. La evidencia más directa de su tesis corresponde a una velocidad cercana a 1.5–1.54 m/s y 1500 RPM. La banda 1.4–1.7 m/s se propone para estudiar variaciones moderadas alrededor de ese punto, no porque la tesis demuestre que todos los coeficientes sean constantes dentro de ella.

La validez debe juzgarse por separado en tres aspectos: (i) error de las aproximaciones geométricas, (ii) linealidad hidrodinámica de casco y aletas y (iii) proximidad a las condiciones en las que se estimaron o ajustaron los coeficientes.

## 2. Qué hipótesis utiliza Prestero

Se emplea un sistema de referencia solidario al vehículo, con velocidades lineales `u`, `v`, `w` y velocidades angulares `p`, `q`, `r`. Las velocidades que intervienen en las expresiones hidrodinámicas deben ser **relativas al agua**. Si hay corriente, no corresponde usar directamente la velocidad respecto del suelo.

### 2.1 Lift del casco (*body lift*)

Prestero estima la pendiente de lift del cuerpo mediante una correlación empírica de Hoerner:

$$
 c_{yd\beta}^{\circ}=\left(\frac{l}{d}\right)c_{y\beta}^{\circ},
 \qquad c_{y\beta}^{\circ}=0.003\ \mathrm{deg^{-1}}
$$

La correlación se indica para `6.7 ≤ l/d ≤ 10`. La pendiente se convierte a radianes mediante:

$$
 c_{yd\beta}=c_{yd\beta}^{\circ}\frac{180}{\pi}
$$

Para las dimensiones utilizadas del REMUS, `l = 1.33 m` y `d = 0.191 m`:

$$
\frac{l}{d}=6.96
$$

Por lo tanto, la geometría queda dentro del intervalo de esbeltez citado para esa correlación. Los coeficientes de fuerza se expresan como:

$$
Y_{uv,l}=Z_{uw,l}=-\frac{1}{2}\rho d^2c_{yd\beta}
$$

La expresión representa una pendiente de lift constante: dentro del rango lineal supuesto, la fuerza es proporcional al ángulo de incidencia. Para calcular momentos, Prestero concentra la fuerza en un centro de presión estimado a partir de la longitud del casco; esto reemplaza la distribución real de presiones por una fuerza equivalente aplicada en un punto.

### 2.2 Lift de las aletas (*fin lift*)

Para una aleta, Prestero utiliza:

$$
L_{fin}=\frac{1}{2}\rho C_{L\alpha}S_{fin}\delta_e V_e^2
$$

`S_fin` es el área de **una** aleta, `δ_e` el ángulo efectivo en radianes y `V_e` la velocidad local. La pendiente se estima mediante:

$$
C_{L\alpha}=\left[\frac{1}{2\bar a\pi}+\frac{1}{\pi AR_e}\right]^{-1},
\qquad AR_e=2\frac{b_{fin}^2}{S_{fin}},
\qquad \bar a\approx0.9
$$

Con `S_fin = 6.65 × 10⁻³ m²` y `b_fin = 8.57 × 10⁻² m`, se obtiene `AR = 1.1044`, `AR_e = 2.2089` y `C_Lα ≈ 3.1158 rad⁻¹`.

Como hay dos aletas por par, al sumar sus fuerzas el factor dos cancela el `1/2` de la presión dinámica. Por eso, usando el área de una aleta:

$$
A_{fin}=\rho C_{L\alpha}S_{fin}\approx21.34\ \mathrm{kg/m}
$$

Este resultado ya contempla el par; no debe multiplicarse otra vez por dos. La hipótesis hidrodinámica central es `C_L ≈ C_Lα δ_e`, es decir, una curva de lift lineal con pendiente constante.

*Nota acerca del AR:* Según el Claude, el echo de que se tenga $AR_e = 2*AR$ es debido a que se hace una artimaña de considerar un espejo en la raíz del fin en donde se une al casco dado que la fórmula a secas es para una aleta completa y no para media ala.
No, la reflexión **no** es el otro rudder. Es una aleta **imaginaria**, que existe sólo en el cálculo.

La fórmula de Hoerner,

$$C_{L\alpha}=\left[\frac{1}{2\pi\bar a}+\frac{1}{\pi AR}\right]^{-1},$$

está pensada para un ala **aislada**, con punta libre en **los dos** extremos. La aleta del REMUS tiene punta libre sólo en uno (el otro extremo está pegado al casco). Para poder usar la fórmula, se reemplaza el casco por una aleta espejo. Con eso queda un ala completa, con puntas libres en los dos extremos, a la que la fórmula sí se puede aplicar.

**Por qué se puede hacer.** El casco no deja pasar el flujo a través de él. Es decir la componente normal al casco de la velocidad del flujo en la superficie del caso tiene que ser nula porque no lo puede atravesar. En el plano del espejo, en un ala completa simétrica, el flujo tampoco lo cruza porque si lo cruzara no sería un plano de simetría (la única manera de conservar la continuidad en ese plano es que la componente normal a ese plano de la velocidad del fluido sea nula). Entonces el flujo alrededor de la aleta real es el mismo en los dos casos, y el lift por unidad de área es el mismo. Por eso se usa $C_{L\alpha}$ del ala completa en la aleta real:

- Ala completa: envergadura $2b$, área $2S$, y $AR=(2b)^2/(2S)=2b^2/S$.
- Ese valor es el $AR_e$ de la tesis.

## 3. Aproximaciones geométricas y su error

### 3.1 Casco: ángulo pequeño y velocidad longitudinal dominante

En el plano vertical y horizontal se usan, respectivamente:

$$
\alpha_b=\arctan\left(\frac{w}{u}\right)\approx\frac{w}{u},
\qquad
\beta_b=\arctan\left(\frac{v}{u}\right)\approx\frac{v}{u}
$$

También se aproxima la velocidad resultante por la longitudinal: `V ≈ u`. La tabla cuantifica los errores geométricos de esas sustituciones. El error angular compara `tan(α)` con `α` (en radianes); los otros dos comparan `V` con `u` y `V²` con `u²`.

| Ángulo | Error en `tan(α) ≈ α` | Error en `V ≈ u` | Error en `V² ≈ u²` |
|---:|---:|---:|---:|
| 2° | 0.04 % | 0.06 % | 0.12 % |
| 5° | 0.25 % | 0.38 % | 0.77 % |
| 7° | 0.50 % | 0.75 % | 1.51 % |
| 10° | 1.03 % | 1.54 % | 3.11 % |
| 12° | 1.49 % | 2.23 % | 4.52 % |
| 15° | 2.35 % | 3.53 % | 7.18 % |
| 20° | 4.27 % | 6.42 % | 13.25 % |

**Interpretación:** las aproximaciones geométricas son muy precisas en torno a 5°. A 10°, el error en el ángulo sigue siendo pequeño, pero la diferencia en presión dinámica ya supera el 3 %. Esto solo cuantifica los errores trigonométricos y cinemáticos; **no demuestra que el lift real siga siendo lineal hasta esos ángulos**.

Para el casco conviene monitorear la incidencia resultante, además de sus componentes:

$$
\alpha_b=\operatorname{atan2}(w,u),\quad
\beta_b=\operatorname{atan2}(v,u),\quad
\gamma_b=\operatorname{atan2}\left(\sqrt{v^2+w^2},u\right)
$$

### 3.2 Aletas: velocidad local y ángulo efectivo

Por la posición de las aletas respecto del centro de gravedad, la rotación del vehículo modifica el flujo local:

$$
\begin{aligned}
u_{fin}&=u+z_{fin}q-y_{fin}r\\
v_{fin}&=v+x_{fin}r-z_{fin}p\\
w_{fin}&=w+y_{fin}p-x_{fin}q\\
\end{aligned}
$$

Prestero desprecia algunos términos asociados a `y_fin` y `z_fin`, pero conserva los términos debidos al brazo axial `x_fin` y a las velocidades angulares de pitch y yaw. Las aproximaciones resultantes son:

$$
\beta_{re}\approx\frac{v+x_{fin}r}{u},
\qquad
\beta_{se}\approx\frac{w-x_{fin}q}{u}
$$

Los ángulos efectivos, que son los relevantes para el lift, quedan:

$$
\delta_{re}=\delta_r-\beta_{re},
\qquad
\delta_{se}=\delta_s+\beta_{se}
$$

Por lo tanto, la deflexión comandada no es igual al ángulo de ataque de la aleta: también interviene el flujo local, que depende de las velocidades lineales y angulares. Para comprobar las simplificaciones se proponen dos tolerancias prácticas: diferencia entre ángulo exacto y aproximado menor o igual a 0.5°, y diferencia relativa entre `u_fin` y `u` menor o igual a 2 %. Son tolerancias elegidas para este estudio, no valores prescritos por Prestero.

## 4. Límites hidrodinámicos de los ángulos

La aproximación geométrica de ángulo pequeño y la hipótesis de lift lineal son cuestiones distintas. Aunque `atan(x) ≈ x` tenga poco error, el flujo real puede separarse y hacer que `C_L` deje de ser proporcional al ángulo. También pueden influir el número de Reynolds, la interacción entre casco, hélice y aletas y la historia del flujo.

### 4.1 Casco

Prestero utiliza una pendiente empírica de Hoerner para el casco con `l/d = 6.96`, dentro del intervalo de esbeltez citado. Li y Su (2015) también encuentran una región aproximadamente lineal de *body lift* a ángulos pequeños, pero no establecen un ángulo universal preciso donde termina la linealidad.

Criterio conservador propuesto:

- **Operación nominal:** `|γ_b| ≤ 5°`.
- **Precaución:** entre 5° y 7°.
- **Fuera de la envolvente recomendada sin validación adicional:** por encima de 7°.

El límite de 5° es una elección prudente para mantener pequeños los errores geométricos y limitar la extrapolación de una pendiente empírica; no es un límite experimental medido para el REMUS.

### 4.2 Aletas

La tesis utiliza una pendiente de lift constante y reconoce que los *stern planes* reales entran en pérdida alrededor de 12° o antes de 15° de incidencia efectiva. No proporciona una polar completa que permita fijar con precisión el comienzo de la no linealidad.

Criterio conservador propuesto para cada par:

- **Operación nominal:** `|δ_re| ≤ 5°` y `|δ_se| ≤ 5°`.
- **Precaución:** entre 5° y 7°.
- **Validez incierta del lift lineal:** por encima de 7°.
- Evitar la región de 12–15°, asociada en la tesis con la pérdida de los *stern planes*.

El límite de operación nominal no debe confundirse con el ángulo de pérdida: se elige para mantener margen respecto de la no linealidad y de la pérdida.

## 5. Velocidad de operación y número de Reynolds

### 5.1 Velocidad de referencia

Prestero informa una velocidad de navegación de aproximadamente **1.51 m/s (3 kn) a 1500 RPM** y utiliza **1.54 m/s** como condición inicial en sus simulaciones. También supone pequeñas desviaciones respecto de esa velocidad. Por ello, la condición mejor respaldada por el trabajo es:

$$
U_0\approx1.5\text{–}1.54\ \mathrm{m/s},\qquad n_p=1500\ \mathrm{RPM}
$$

Se propone estudiar inicialmente entre **1.4 y 1.7 m/s** para analizar variaciones moderadas alrededor del punto de referencia. La tesis no demuestra que los coeficientes sean constantes en toda esa banda; es una banda práctica para simulación y sensibilidad. A mayor distancia de 1.5–1.54 m/s, mayor cautela al extrapolar los coeficientes.

Las condiciones geométricas dependen de cocientes como `v/u`, `w/u`, `x_fin r/u` y `x_fin q/u`; por eso no existe una velocidad mínima universal que garantice por sí sola la validez. La velocidad sí modifica las cargas (aproximadamente con `U²`), el Reynolds y la autoridad de las aletas.

### 5.2 Reynolds del casco

El número de Reynolds es:

$$
Re=\frac{U L_c}{\nu}
$$

Prestero utiliza para agua de mar a 15 °C `ν = 1.19 × 10⁻⁶ m²/s`. Para mantener coherencia con la longitud usada en el cálculo de lift, aquí se toma `L_c = 1.33 m`:

| Velocidad | `Re_hull` para `L_c = 1.33 m` |
|---:|---:|
| 1.4 m/s | `1.56 × 10⁶` |
| 1.54 m/s | `1.72 × 10⁶` |
| 1.7 m/s | `1.90 × 10⁶` |

**Discrepancia a tener presente:** en su apartado de Reynolds, Prestero menciona `L_c = 1.7 m`, `U = 1.5 m/s` y `ν = 1.19 × 10⁻⁶ m²/s`, pero informa `Re = 1.3 × 10⁶`. La sustitución directa de esos datos da aproximadamente `2.14 × 10⁶`. Para no propagar la discrepancia, los valores de la tabla se calcularon explícitamente con `L_c = 1.33 m`.

### 5.3 Reynolds de las aletas

Como estimación inicial de la cuerda característica:

$$
c_{fin}\approx\frac{S_{fin}}{b_{fin}}=
\frac{0.00665}{0.0857}\approx0.0776\ \mathrm{m}
$$

Es una cuerda media geométrica aproximada; si se conoce la geometría completa, debe usarse la cuerda característica adecuada. Con `U_fin ≈ U`:

| Velocidad | `Re_fin` estimado |
|---:|---:|
| 1.4 m/s | `9.13 × 10⁴` |
| 1.54 m/s | `1.00 × 10⁵` |
| 1.7 m/s | `1.11 × 10⁵` |

El Reynolds de las aletas es del orden de `10⁵`, menor que el del casco, del orden de `10⁶`. Por ello, la pendiente de lift de las aletas puede ser sensible a la viscosidad, la transición de capa límite y la separación. Para un cálculo más preciso debe usarse la velocidad local `V_fin`, no simplemente `u`.

**El Reynolds no fija por sí solo el ángulo límite de linealidad.** Permite comparar regímenes de flujo; para determinar hasta qué ángulo es lineal una curva de lift se necesitan datos de `C_L(α)` para una geometría y un Reynolds comparables.

## 6. Efecto de las velocidades angulares

Las aletas pueden experimentar una incidencia importante aun cuando el casco tenga poca deriva o pitch. Si, como ejemplo, se supone `v = w = 0`, deflexiones nulas y solo se considera el brazo axial, entonces:

$$
|\beta_{re}|\approx\frac{|x_{fin}r|}{U},
\qquad
|\beta_{se}|\approx\frac{|x_{fin}q|}{U}
$$

Para `x_fin = -0.638 m`, `U = 1.54 m/s` y una incidencia límite de 5°:

$$
|r|,|q|\leq\frac{U\tan(5^\circ)}{|x_{fin}|}
=0.211\ \mathrm{rad/s}\approx12.1^\circ/\mathrm{s}
$$

Este valor es solo ilustrativo: no es un límite universal de pitch/yaw rate. Las velocidades transversales y las deflexiones de mando también contribuyen al ángulo efectivo y reducen el margen disponible.

## 7. Calibración e incertidumbres del modelo

El modelo de Prestero no está compuesto exclusivamente por coeficientes teóricos exactos. Combina correlaciones empíricas, estimaciones geométricas y coeficientes ajustados al comparar simulaciones con ensayos.

- **Incertidumbre del lift del casco:** Prestero señala que los métodos que comparó para estimar el *body lift* podían diferir considerablemente y recomienda ensayos específicos del REMUS, por ejemplo en tanque de remolque o brazo rotatorio.
- **Coeficientes ajustados:** algunos términos de fuerza y momento se modificaron para mejorar la concordancia con los ensayos. Por eso, el modelo final debe entenderse como una combinación de teoría, correlaciones y calibración.
- **Condiciones iniciales:** algunas velocidades y tasas iniciales de los ensayos no se midieron directamente y fueron estimadas, lo que agrega incertidumbre a la comparación.
- **Alineación de aletas:** Prestero advierte que el transporte y la manipulación podían producir desalineaciones de hasta aproximadamente 5°. Esto es relevante porque es del mismo orden que el límite angular nominal propuesto; una desalineación debe incluirse al determinar el ángulo efectivo real.
- **Pérdida:** la hipótesis lineal de las aletas no representa la pérdida real, que la tesis sitúa alrededor de 12° o antes de 15° para los *stern planes*.

## 8. Qué aportan los trabajos complementarios

Estos trabajos ayudan a interpretar las limitaciones, pero no sustituyen las ecuaciones de Prestero en el modelo que se propone utilizar.

### Li y Su (2015), *Dynamics of REMUS AUV in Ocean Current*

Estudian el REMUS 100 y calculan coeficientes mediante CFD. Para el *body lift* fijan `u = 1.5 m/s` y varían la velocidad transversal de 0.1 a 1.0 m/s (incidencias aproximadas de 3.8° a 33.7°). Separan *lift* y *cross-flow drag*; identifican una región lineal a ángulos pequeños, sin precisar un límite angular universal. Informan `Y_uv = -17.9 kg/m` por CFD frente a `-28.6 kg/m` atribuido a Prestero. La diferencia advierte sobre la incertidumbre de la magnitud del coeficiente del casco, pero no invalida por sí sola la formulación.

### Zhang et al. (2026), *A CFD-in-the-Loop Control Simulation and Parameter Optimization Framework for Large-Angle Yaw Maneuvers of AUVs*

Utilizan el REMUS 100 y comparan el modelo linealizado de Prestero con CFD y datos experimentales. En una maniobra de pitch, el cambio experimental informado es 17.2°, el modelo lineal predice 37.4° y CFD 17.9°. En yaw, los valores son 51.9°, 48.4° y 52.4°, respectivamente. Esto muestra que la concordancia puede variar entre planos; no identifica por sí solo qué coeficiente causa la diferencia ni establece el ángulo efectivo de ataque de las aletas. La deflexión comandada de 4° que aparece en esos ensayos no debe confundirse con el ángulo efectivo.

### Madan e Issac (2017), *Hydrodynamic Analysis of AUV Hulls Using Semi-empirical and CFD Approach*

Comparan Munk, Allen–Perkins, Hopkins y Jorgensen en cascos con `L/D = 8.5`, `10.5` y `12.5`. El REMUS considerado tiene `L/D ≈ 6.96`, por lo que no corresponde trasladar directamente sus resultados cuantitativos. El trabajo es útil como referencia metodológica sobre modelos semiempíricos del casco y muestra que la precisión en fuerzas y momentos no necesariamente se conserva en el mismo rango angular.

### Ariza et al. (2020), *Dynamic System Identification of Underwater Vehicles Using Multi-Output Gaussian Processes*

Utilizan un modelo de primeros principios del REMUS para generar datos de entrenamiento y validación de modelos Gaussian Process alrededor de 1.5 m/s. Es una metodología posible para una etapa futura de identificación, pero los datos sintéticos no constituyen una validación experimental independiente de las hipótesis hidrodinámicas de Prestero; por eso no proporciona límites físicos de ángulo o velocidad.

## 9. Verificación en MATLAB

El siguiente bloque permite registrar los ángulos exactos, los aproximados y los errores de las simplificaciones. Se supone que las velocidades angulares y las deflexiones están en radianes y que `u`, `v`, `w`, `p`, `q`, `r` son velocidades relativas al agua.

```matlab
% Velocidades locales exactas de la aleta
ufin = u + zfin*q - yfin*r;
vfin = v + xfin*r - zfin*p;
wfin = w + yfin*p - xfin*q;

% Angulos de incidencia del casco
alpha_body = atan2(w, u);
beta_body  = atan2(v, u);
gamma_body = atan2(hypot(v,w), u);

% Angulos locales exactos y efectivos
beta_re_exact = atan2(vfin, ufin);
beta_se_exact = atan2(wfin, ufin);
delta_re_exact = delta_r - beta_re_exact;
delta_se_exact = delta_s + beta_se_exact;

% Aproximaciones de Prestero
beta_re_P = (v + xfin*r)./u;
beta_se_P = (w - xfin*q)./u;

% Errores de las aproximaciones
err_beta_re_deg = rad2deg(beta_re_exact - beta_re_P);
err_beta_se_deg = rad2deg(beta_se_exact - beta_se_P);
err_ufin_pct = 100*abs(ufin-u)./abs(u);
```

Para considerar que una maniobra permanece dentro de la envolvente propuesta, comprobar durante **toda** la simulación:

- `abs(gamma_body) ≤ deg2rad(5)`.
- `abs(delta_re_exact) ≤ deg2rad(5)` y `abs(delta_se_exact) ≤ deg2rad(5)`.
- `abs(err_beta_re_deg) ≤ 0.5` y `abs(err_beta_se_deg) ≤ 0.5`.
- `err_ufin_pct ≤ 2`.
- `u` y `ufin` positivos y suficientemente alejados de cero.
- La velocidad relativa al agua dentro de la banda elegida para el estudio.

Si una condición se incumple, no significa que el vehículo no pueda ejecutar la maniobra; significa que la trayectoria sale de la envolvente elegida para confiar en las simplificaciones de Prestero y sus resultados deben interpretarse con cautela.

## 10. Referencias

1. **Prestero, T. (2001).** *Verification of a Six-Degree of Freedom Simulation Model for the REMUS Autonomous Underwater Vehicle*. MIT/WHOI Joint Program, tesis de maestría. [MIT DSpace](https://dspace.mit.edu/entities/publication/727deeca-8cf5-441a-9287-707a0d957fa6) · [Copia PDF](https://scispace.com/pdf/verification-of-a-six-degree-of-freedom-simulation-model-for-4n98272on0.pdf). En particular: capítulo 4, §§4.2–4.7; capítulo 8, §8.1; capítulo 9, §9.5.
2. **Li, B. y Su, T.-C. (2015).** *Dynamics of REMUS AUV in Ocean Current*. Proceedings of the Twenty-fifth International Ocean and Polar Engineering Conference. [ResearchGate](https://www.researchgate.net/publication/283882740_Dynamics_of_REMUS_AUV_in_ocean_current).
3. **Zhang, D. et al. (2026).** *A CFD-in-the-Loop Control Simulation and Parameter Optimization Framework for Large-Angle Yaw Maneuvers of AUVs*. Journal of Marine Science and Engineering, 14(8), 716. [DOI](https://doi.org/10.3390/jmse14080716).
4. **Madan, A. D. y Issac, M. T. (2017).** *Hydrodynamic Analysis of AUV Hulls Using Semi-empirical and CFD Approach*. Universal Journal of Mechanical Engineering, 5(5), 137–143. [DOI](https://doi.org/10.13189/ujme.2017.050501) · [PDF](https://www.hrpub.org/download/20171130/UJME1-15109953.pdf).
5. **Ariza Ramirez, W. et al. (2020).** *Dynamic System Identification of Underwater Vehicles Using Multi-Output Gaussian Processes*. [arXiv:2006.02194](https://arxiv.org/abs/2006.02194).

---

**Idea central:** las aproximaciones geométricas de Prestero son muy precisas para incidencias pequeñas; la principal incertidumbre no es el uso de `atan(x) ≈ x`, sino mantener lineales las curvas de lift y conservar coeficientes calibrados cerca de su condición de referencia. Por eso se propone operar inicialmente alrededor de 1.5–1.54 m/s, con incidencia del casco y ángulos efectivos de las aletas dentro de ±5°, y verificar las velocidades locales en cada maniobra. Estos son criterios prudentes de uso del modelo, no una validación experimental de toda la envolvente.

Vamos a empezar desde cero, como si tuviéramos un REMUS flotando en una pileta y quisiéramos entender qué agua le llega al casco y a cada una de sus aletas.

Lo más importante es entender que **Prestero no está calculando simplemente el ángulo que tiene el vehículo respecto de la horizontal. Está calculando el ángulo con el que el vehículo se desplaza respecto del agua y el ángulo con el que el agua incide sobre las aletas**.

Son cosas relacionadas, pero no son exactamente lo mismo.

Voy a separar el problema en dos partes: el casco (*body lift*) y las aletas (*fin lift*).

# Resumen: todas las aproximaciones geométricas, una al lado de la otra**

Ahora que vimos cómo se obtiene cada expresión, podemos resumir qué está haciendo Prestero.

| Elemento                           | Expresión original       | Aproximación     |
| ---------------------------------- | ------------------------ | ---------------- |
| Ángulo vertical del casco          | $(\arctan(w/u)$)       | $(w/u$)        |
| Ángulo lateral del casco           | $(\arctan(v/u)$)       | $(v/u$)        |
| Velocidad del casco                | $(\sqrt{u^2+v^2+w^2}$) | $(u$)          |
| Velocidad longitudinal de la aleta | $(u+z_fq-y_fr$)        | $(u$)          |
| Velocidad lateral de la aleta      | $(v+x_fr-z_fp$)        | $(v+x_fr$)     |
| Velocidad vertical de la aleta     | $(w+y_fp-x_fq$)        | $(w-x_fq$)     |
| Ángulo del rudder                  | $(\arctan(v_f/u_f)$)   | $((v+x_fr)/u$) |
| Ángulo del stern plane             | $(\arctan(w_f/u_f)$)   | $((w-x_fq)/u$) |
| Velocidad efectiva del rudder      | $(\sqrt{u_f^2+v_f^2}$) | $(u$)          |
| Velocidad efectiva del stern plane | $(\sqrt{u_f^2+w_f^2}$) | $(u$)          |

La tabla muestra las simplificaciones geométricas y cinemáticas. Todavía falta una hipótesis diferente, que es la linealidad de la curva de lift.