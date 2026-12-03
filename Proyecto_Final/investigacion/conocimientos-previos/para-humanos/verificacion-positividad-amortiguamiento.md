La matriz de amortiguamiento cuadrático $D(\nu) = D_q \operatorname{diag}(\vert{}\nu_i\vert{})$ es definida positiva para todo $\nu \neq \mathbf{0}$ (y semidefinida positiva en $\nu = \mathbf{0}$), pero no es estrictamente definida positiva para todo $\nu \in \mathbb{R}^6$ si alguna componente de velocidad es nula.

1. Definición de la matriz $D(\nu)$ y condición de positividad

Distribuyendo el signo negativo inicial de tu expresión, la matriz de coeficientes $D_{q}$ queda:
$$D_{q}=\left[\begin{matrix}3.92&0&0&0&0&0\\ 0&1320&0&0&0&-3.10\\ 0&0&1310&0&3.10&0\\ 0&0&0&0.13&0&0\\ 0&0&4.50&0&84.2&0\\ 0&-4.50&0&0&0&84.2\end{matrix}\right]$$
Sea $\nu = [u, v, w, p, q, r]^T \in \mathbb{R}^6$ el vector de velocidades generalizadas del AUV y $\Lambda(\nu) = \operatorname{diag}(\vert{}u\vert{}, \vert{}v\vert{}, \vert{}w\vert{}, \vert{}p\vert{}, \vert{}q\vert{}, \vert{}r\vert{})$. La matriz dependiente de la velocidad es:
$$D(\nu )=D_{q}\Lambda (\nu )$$
En dinámica de vehículos marinos (notación de Fossen), una matriz no simétrica $D(\nu)$ se define como definida positiva si la potencia disipada por el amortiguamiento es estrictamente positiva para todo vector de velocidad no nulo:
$$\nu ^{T}D(\nu )\nu >0\quad \forall \nu \ne \mathbf{0}$$

2. Expansión de la forma cuadrática $\nu^T D(\nu) \nu$

Primero aplicamos $\Lambda(\nu)$ sobre $\nu $, obteniendo el vector $\tilde{\nu} = \Lambda(\nu)\nu = [u\vert{}u\vert{}, v\vert{}v\vert{}, w\vert{}w\vert{}, p\vert{}p\vert{}, q\vert{}q\vert{}, r\vert{}r\vert{}]^T$. Luego desarrollamos el producto escalar $\nu^T D_q \tilde{\nu}$:
$\nu ^{T}D(\nu )\nu =3.92\,u^{2}|{}u|{}+0.13\,p^{2}|{}p|{}+\underbrace{1320\,v^{2}|{}v|{}-3.10\,vr|{}r|{}-4.50\,rv|{}v|{}+84.2\,r^{2}|{}r|{}}_{\text{Subsistema\ Sway-Yaw\ }(v,r)}+\underbrace{1310\,w^{2}|{}w|{}+3.10\,wq|{}q|{}+4.50\,qw|{}w|{}+84.2\,q^{2}|{}q|{}}_{\text{Subsistema\ Heave-Pitch\ }(w,q)}$
Observamos que el sistema se desacopla en dos términos independientes positivos y dos subsistemas planos de $2 \times 2$:
1. Surge ($u$) y Roll ($p$):
$$3.92\,|{}u|{}^{3}+0.13\,|{}p|{}^{3}\ge 0$$
Estos términos son estrictamente positivos siempre que $u \neq 0$ o $p \neq 0$.
2. Subsistema Heave-Pitch ($w, q$):
Agrupando y acotando mediante la desigualdad triangular ($a \le \vert{}a\vert{}$):
$$f_{wq}(w,q)=1310\,|{}w|{}^{3}+84.2\,|{}q|{}^{3}+3.10\,wq|{}q|{}+4.50\,qw|{}w|{}$$
En el peor caso (cuando $w$ y $q$ tienen signos opuestos):
$$f_{wq}(w,q)\ge 1310\,|{}w|{}^{3}+84.2\,|{}q|{}^{3}-3.10\,|{}w|{}|{}q|{}^{2}-4.50\,|{}q|{}|{}w|{}^{2}$$
3. Subsistema Sway-Yaw ($v, r$):
De forma análoga:
$$f_{vr}(v,r)=1320\,|{}v|{}^{3}+84.2\,|{}r|{}^{3}-3.10\,vr|{}r|{}-4.50\,rv|{}v|{}$$
Acotando en el peor caso (cuando $v$ y $r$ tienen el mismo signo):
$$f_{vr}(v,r)\ge 1320\,|{}v|{}^{3}+84.2\,|{}r|{}^{3}-3.10\,|{}v|{}|{}r|{}^{2}-4.50\,|{}r|{}|{}v|{}^{2}$$

3. Demostración de positividad por desigualdad de Young

Para demostrar que los términos cruzados cúbicos nunca superan a los términos diagonales cúbicos, aplicamos la desigualdad de Young para exponentes conjugados ($p=3, q=3/2$), que establece que para todo $a, b \ge 0$ y $\epsilon > 0$:
$$ab^{2}\le \frac{\epsilon ^{3}}{3}a^{3}+\frac{2}{3\epsilon ^{3/2}}b^{3}$$
Tomando $\epsilon = 1$ (o simplemente usando la media aritmético-geométrica $x^2 y \le \frac{2}{3}x^3 + \frac{1}{3}y^3$):
• $$\vert{}w\vert{}\vert{}q\vert{}^2 \le \frac{1}{3}\vert{}w\vert{}^3 + \frac{2}{3}\vert{}q\vert{}^3$$
• $$\vert{}q\vert{}\vert{}w\vert{}^2 \le \frac{2}{3}\vert{}w\vert{}^3 + \frac{1}{3}\vert{}q\vert{}^3$$
Sustituyendo estas cotas en los términos negativos de $f_{wq}(w, q)$:
$$3.10\,|{}w|{}|{}q|{}^{2}+4.50\,|{}q|{}|{}w|{}^{2}\le 3.10\left(\frac{1}{3}|{}w|{}^{3}+\frac{2}{3}|{}q|{}^{3}\right)+4.50\left(\frac{2}{3}|{}w|{}^{3}+\frac{1}{3}|{}q|{}^{3}\right)$$
$$3.10\,|{}w|{}|{}q|{}^{2}+4.50\,|{}q|{}|{}w|{}^{2}\le \left(\frac{3.10+9.00}{3}\right)|{}w|{}^{3}+\left(\frac{6.20+4.50}{3}\right)|{}q|{}^{3}=4.033\,|{}w|{}^{3}+3.567\,|{}q|{}^{3}$$
Restando esta cota superior a los términos principales de $f_{wq}(w, q)$:
$$f_{wq}(w,q)\ge (1310-4.033)|{}w|{}^{3}+(84.2-3.567)|{}q|{}^{3}=1305.967\,|{}w|{}^{3}+80.633\,|{}q|{}^{3}>0\quad \forall (w,q)\ne (0,0)$$
Aplicando exactamente el mismo procedimiento al subsistema $(v, r)$:
$$f_{vr}(v,r)\ge (1320-4.033)|{}v|{}^{3}+(84.2-3.567)|{}r|{}^{3}=1315.967\,|{}v|{}^{3}+80.633\,|{}r|{}^{3}>0\quad \forall (v,r)\ne (0,0)$$

4. Conclusión y observación técnica importante

Sumando todas las contribuciones, obtenemos una cota inferior estricta para la energía disipada:
$$\nu ^{T}D(\nu )\nu \ge 3.92\,|{}u|{}^{3}+1315.97\,|{}v|{}^{3}+1305.97\,|{}w|{}^{3}+0.13\,|{}p|{}^{3}+80.63\,|{}q|{}^{3}+80.63\,|{}r|{}^{3}$$
• Como operador no lineal ($\nu^T D(\nu) \nu > 0$): Se cumple que $\nu^T D(\nu) \nu > 0$ para todo $\nu \neq \mathbf{0}$, lo que garantiza que el amortiguamiento cuadrático es estrictamente disipativo (pasivo) en todo el espacio de estados.
• Como matriz evaluada en un punto ($x^T D(\nu) x > 0, \, \forall x \neq \mathbf{0}$): La matriz $D(\nu)$ es estrictamente definida positiva si y solo si todas las componentes de $\nu $ son distintas de cero ($\nu_i \neq 0, \, \forall i$). Si alguna velocidad $\nu_i = 0$, la columna $i$ de $D(\nu)$ se anula, haciendo que $D(\nu)$ sea semidefinida positiva en ese instante.