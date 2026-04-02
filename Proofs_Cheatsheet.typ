// MIDA 1 — Mathematical Proofs Cheatsheet
// Color-coded: Red=Theorem Statements, Indigo=Proofs/Derivations, Teal=Key Notes/Remarks

#import "prelude.typ": *

#set page(flipped: true, paper: "a4", margin: (x: 1.0cm, y: 1.0cm))
#set text(font: "Libertinus Serif", size: 8pt)
#set par(leading: 0.4em, spacing: 0.5em)
#set block(spacing: 0.5em)
#set heading(numbering: none, outlined: false)
#set enum(indent: 0pt, spacing: 0.35em)
#set list(indent: 0pt, spacing: 0.35em)

#show heading.where(level: 1): it => block(
  text(fill: rgb("#1a365d"), weight: "bold", size: 11pt, it),
  below: 0.3em,
  above: 0.5em,
)
#show heading.where(level: 2): it => block(
  text(fill: rgb("#2b6cb0"), weight: "bold", size: 9pt, it),
  below: 0.25em,
  above: 0.4em,
)

// ── Compact color boxes ──
#let cbox(title, body, color) = block(
  stroke: (left: 2.5pt + color),
  inset: (left: 5pt, y: 2.5pt, right: 3pt),
  width: 100%,
  above: 0.35em,
  below: 0.35em,
  [#text(fill: color, weight: "bold", size: 7.5pt)[#title] #body],
)

#let thm(title, body) = cbox("Theorem: " + title, body, rgb("#c53030")) // Deep Red
#let prf(title, body) = cbox("Proof: " + title, body, rgb("#2c5282")) // Indigo/Blue
#let deriv(title, body) = cbox("Derivation: " + title, body, rgb("#2c7a7b")) // Teal
#let note(title, body) = cbox("Note: " + title, body, rgb("#d69e2e")) // Dark Gold/Orange

#let hline() = line(length: 100%, stroke: 0.3pt + luma(180))

#align(center)[
  #text(size: 13pt, weight: "bold", fill: rgb("#1a365d"))[MIDA 1 — Mathematical Proofs Cheatsheet]\
  #text(size: 7.5pt)[Model Identification and Data Analysis — Complete Derivations and Proofs]
  #v(0.2em)
]

#columns(3, gutter: 12pt)[

  // ╔══════════════════════════════════════════════╗
  // ║  1. STOCHASTIC PROCESSES                     ║
  // ╚══════════════════════════════════════════════╝
  = 1. Stochastic Processes
  #hline()

  #thm([Cauchy-Schwarz Inequality for Covariance], [
    For any two random variables $v(t_1)$ and $v(t_2)$:
    $ |"Cov"[v(t_1), v(t_2)]| <= sqrt("Var"[v(t_1)] dot "Var"[v(t_2)]) $
  ])

  #prf([Cauchy-Schwarz Inequality], [
    Consider the random vector $bold(v) = vec(v(t_1), v(t_2))$. Its variance (covariance) matrix is:
    $ "Var"[bold(v)] = mat("Var"[v(t_1)], "Cov"[v(t_1), v(t_2)]; "Cov"[v(t_1), v(t_2)], "Var"[v(t_2)]) $
    Since any covariance matrix is positive semi-definite ($"Var"[bold(v)] >= 0$), its determinant must be non-negative:
    $ det("Var"[bold(v)]) = "Var"[v(t_1)] dot "Var"[v(t_2)] - "Cov"[v(t_1), v(t_2)]^2 >= 0 $
    $ ==> "Cov"[v(t_1), v(t_2)]^2 <= "Var"[v(t_1)] dot "Var"[v(t_2)] $
    Taking the square root on both sides yields the inequality:
    $ |"Cov"[v(t_1), v(t_2)]| <= sqrt("Var"[v(t_1)] dot "Var"[v(t_2)]) $
  ])

  #thm([Symmetry of Covariance function for SSPs], [
    For a weakly stationary process (SSP), the covariance function is even:
    $ gamma(tau) = gamma(-tau) quad forall tau $
  ])

  #prf([Symmetry of Covariance], [
    By definition of covariance for a stationary process with mean $mu$:
    $ gamma(tau) = EE[(v(t) - mu)(v(t+tau) - mu)] $
    Since expectation of the product of scalars is commutative:
    $ gamma(tau) = EE[(v(t+tau) - mu)(v(t) - mu)] $
    Letting $t' = t + tau$, we can rewrite the expectation as:
    $ gamma(tau) = EE[(v(t') - mu)(v(t' - tau) - mu)] = gamma(-tau) $
    Since stationarity guarantees the expectation depends only on the time difference and not the absolute time $t'$, the symmetry holds.
  ])

  // ╔══════════════════════════════════════════════╗
  // ║  2. STOCHASTIC MODELS                        ║
  // ╚══════════════════════════════════════════════╝
  = 2. Stochastic Models
  #hline()

  #thm([AR(1) to $MA(infinity)$ Equivalence], [
    An $AR(1)$ process $v(t) = a v(t-1) + e(t)$ with $|a| < 1$ can be represented as an $MA(infinity)$ process:
    $ v(t) = sum_(k=0)^(infinity) a^k e(t-k) $
  ])

  #prf([AR(1) as $MA(infinity)$ via division], [
    Using the backward shift operator $z^(-1)$, rewrite the AR(1) equation:
    $ (1 - a z^(-1)) v(t) = e(t) ==> v(t) = 1 / (1 - a z^(-1)) e(t) $
    Performing polynomial long division of $1$ by $(1 - a z^(-1))$:
    $ 1 / (1 - a z^(-1)) = 1 + a z^(-1) + a^2 z^(-2) + a^3 z^(-3) + dots $
    Applying this expansion to the noise process $e(t)$ yields:
    $ v(t) = (1 + a z^(-1) + a^2 z^(-2) + dots) e(t) = sum_(k=0)^(infinity) a^k e(t-k) $
    The infinite series converges in mean-square sense iff the coefficients are square-summable:
    $ sum_(k=0)^(infinity) (a^k)^2 = sum_(k=0)^(infinity) a^(2k) = 1 / (1 - a^2) < infinity <==> |a| < 1 $
  ])

  #thm([Null Expected Value for AR(1) Innovations], [
    For $y(t) ~ AR(1)$ and $e(t) ~ WN(0, lambda^2)$, the future noise is uncorrelated with past values of the process:
    $ EE[y(t-tau) e(t)] = 0 quad forall tau > 0 $
  ])

  #prf([Null Expected Value], [
    Express the past value $y(t-tau)$ using its $MA(infinity)$ representation:
    $ y(t-tau) = sum_(i=0)^(infinity) a^i e(t - tau - i) $
    Multiply by $e(t)$ and take the expected value:
    $ EE[y(t-tau) e(t)] = EE[(sum_(i=0)^(infinity) a^i e(t - tau - i)) e(t)] = sum_(i=0)^(infinity) a^i EE[e(t - tau - i) e(t)] $
    Since $e(t)$ is white noise, $EE[e(t_1) e(t_2)] = 0$ for $t_1 != t_2$.
    For all $i >= 0$ and $tau > 0$, the index $t - tau - i <= t - tau < t$.
    Thus, $t - tau - i != t$ for all terms, which implies $EE[e(t - tau - i) e(t)] = 0$.
    $ ==> EE[y(t-tau) e(t)] = 0 $
  ])

  #thm([Covariance of Unbiased Model], [
    The covariance function of a process $y(t)$ is identical to the covariance function of its de-biased version $tilde(y)(t) = y(t) - m_y$.
  ])

  #prf([Covariance of Unbiased Model], [
    By definition, $m_y = EE[y(t)]$, which implies $EE[tilde(y)(t)] = EE[y(t) - m_y] = 0$.
    The covariance function of $y(t)$ is:
    $ gamma_y (tau) = EE[(y(t) - m_y)(y(t-tau) - m_y)] $
    Substituting $tilde(y)(t) = y(t) - m_y$ and $tilde(y)(t-tau) = y(t-tau) - m_y$:
    $ gamma_y (tau) = EE[tilde(y)(t) tilde(y)(t-tau)] = gamma_tilde(y) (tau) $
  ])

  // ╔══════════════════════════════════════════════╗
  // ║  3. FREQUENCY DOMAIN                         ║
  // ╚══════════════════════════════════════════════╝
  = 3. Frequency Domain
  #hline()

  #thm([Positivity of Spectral Density], [
    The spectral density function of a stationary process is non-negative:
    $ Gamma(omega) >= 0 quad forall omega $
  ])

  #prf([Positivity of Spectral Density], [
    For a stationary process with rational spectrum, it can be represented as the output of an asymptotically stable filter $W(z)$ driven by white noise $e(t) ~ WN(0, lambda^2)$.
    By spectral factorization, the output spectrum is:
    $ Gamma(omega) = |W(e^(j omega))|^2 Gamma_e(omega) = |W(e^(j omega))|^2 lambda^2 $
    Since the variance $lambda^2 > 0$ and the squared magnitude of the complex frequency response $|W(e^(j omega))|^2 >= 0$, their product must be non-negative:
    $ Gamma(omega) >= 0 quad forall omega in RR $
  ])

  #thm([Variance as Area under Spectrum], [
    The variance of a process is the total area under its spectral density (divided by $2pi$).
  ])

  #prf([Variance as Area under Spectrum], [
    Setting $tau = 0$ in the inverse DFT formula for the covariance:
    $ gamma_y (tau) = 1 / (2 pi) integral_(-pi)^(+pi) Gamma(omega) e^(+j omega tau) dif omega $
    $ gamma(0) = "Var"[y(t)] = 1 / (2pi) integral_(-pi)^(+pi) Gamma(omega) e^0 dif omega = 1 / (2pi) integral_(-pi)^(+pi) Gamma(omega) dif omega $
  ])

  #thm([Theorem of the Gain (Final Value Theorem)], [
    For a stable transfer function $W(z)$ with constant input $u(t) = mu$, the expected value of the steady-state output is $EE[y(t)] = W(1) mu$.
  ])

  #prf([Theorem of the Gain], [
    The steady-state output for a constant input $u(t) = mu$ is:
    $ y(t) = W(z) mu = (sum_(k=0)^infinity w_k z^(-k)) mu $
    Since $mu$ is constant, the time-shift operator has no effect ($z^(-k) mu = mu$):
    $ y(t) = (sum_(k=0)^infinity w_k) mu = W(1) mu $
    Taking expectations: $EE[y(t)] = W(1) mu$.
  ])

  // ╔══════════════════════════════════════════════╗
  // ║  4. REPRESENTATIONS & ALL-PASS FILTERS        ║
  // ╚══════════════════════════════════════════════╝
  = 4. Representations & All-Pass Filters
  #hline()

  #thm([All-Pass Filter Property], [
    Let $T(z) = 1 / q dot (z - q) / (z - 1/q)$ with $|q| > 1$. Then:
    $ T(z) T(z^(-1)) = 1 $
  ])

  #prf([All-Pass Filter Property], [
    Evaluate $T(z^(-1))$ by replacing $z$ with $1/z$:
    $ T(z^(-1)) = 1 / q dot (z^(-1) - q) / (z^(-1) - 1/q) = 1 / q dot (1/z - q) / (1/z - 1/q) = 1 / q dot ((1 - q z)/z) / ((q - z)/(q z)) = 1 / q dot (1 - q z) / z dot (q z) / (q - z) = (1 - q z) / (q - z) $
    Multiply $T(z)$ and $T(z^(-1))$:
    $ T(z) T(z^(-1)) = (1 / q dot (z - q) / (z - 1/q)) dot (1 - q z) / (q - z) = 1 / q dot (z - q) / ((q z - 1)/q) dot (1 - q z) / (-(z - q)) $
    $ T(z) T(z^(-1)) = (z - q) / (q z - 1) dot (-(q z - 1)) / (-(z - q)) = 1 $
  ])

  #thm([All-Pass Filter Spectrum Preservation], [
    Applying the all-pass transformation $tilde(W)(z) = W(z) T(z)$ and $tilde(e)(t) = G(z) e(t)$ where $G(z) = (z-q)/(z-1/q)$ preserves the output spectrum.
  ])

  #prf([Spectrum Preservation], [
    Define $G(z) = (z-q)/(z-1/q)$. Compute the squared magnitude $|G(e^(j omega))|^2$:
    $ |G(e^(j omega))|^2 = G(e^(j omega)) G(e^(-j omega)) = (e^(j omega) - q) / (e^(j omega) - 1/q) dot (e^(-j omega) - q) / (e^(-j omega) - 1/q) $
    $ = (1 + q^2 - q(e^(j omega) + e^(-j omega))) / (1 + 1/q^2 - 1/q (e^(j omega) + e^(-j omega))) = (1 + q^2 - 2q cos(omega)) / (1 + 1/q^2 - 2/q cos(omega)) $
    Multiplying both numerator and denominator by $q^2$:
    $ |G(e^(j omega))|^2 = q^2 dot (1 + q^2 - 2q cos(omega)) / (q^2 + 1 - 2q cos(omega)) = q^2 $
    So the spectrum of $tilde(e)(t) = G(z) e(t)$ is $Gamma_(tilde(e))(omega) = |G(e^(j omega))|^2 lambda^2 = q^2 lambda^2$.
    The spectrum of the output $tilde(y)(t)$ is:
    $ Gamma_(tilde(y))(omega) = |tilde(W)(e^(j omega))|^2 Gamma_(tilde(e))(omega) = |W(e^(j omega)) T(e^(j omega))|^2 q^2 lambda^2 $
    Since $|T(e^(j omega))|^2 = |1/q G(e^(j omega))|^2 = 1/q^2 q^2 = 1$, we get:
    $ Gamma_(tilde(y))(omega) = |W(e^(j omega))|^2 (1) q^2 (1 / q^2) lambda^2 = |W(e^(j omega))|^2 lambda^2 = Gamma_y(omega) $
    The spectrum is preserved.
  ])

  // ╔══════════════════════════════════════════════╗
  // ║  5. PREDICTION                               ║
  // ╚══════════════════════════════════════════════╝
  = 5. Prediction
  #hline()

  #deriv([Optimal ARMAX Predictor], [
    Given the ARMAX process:
    $ y(t) = B(z) / A(z) u(t-d) + C(z) / A(z) e(t) $
    derive the optimal $k$-step ahead predictor $hat(y)(t+k|t)$.
  ])

  #prf([ARMAX Predictor Derivation], [
    Perform long division of $C(z)$ by $A(z)$ for $k$ steps:
    $ C(z) / A(z) = E(z) + z^(-k) F(z) / A(z) $
    where $E(z)$ is of degree $k-1$ and $F(z)$ is the remainder. Rearranging:
    $ C(z) = E(z) A(z) + z^(-k) F(z) ==> A(z) = (C(z) - z^(-k) F(z)) / E(z) $
    Substitute $A(z)$ back into the ARMAX model:
    $ (C(z) - z^(-k) F(z)) / E(z) y(t) = B(z) u(t-d) + C(z) e(t) $
    Multiply both sides by $E(z)$:
    $ C(z) y(t) - z^(-k) F(z) y(t) = B(z) E(z) u(t-d) + C(z) E(z) e(t) $
    $ ==> C(z) y(t) = z^(-k) F(z) y(t) + B(z) E(z) u(t-d) + C(z) E(z) e(t) $
    Divide through by $C(z)$:
    $ y(t) = F(z) / C(z) y(t-k) + (B(z) E(z)) / C(z) u(t-d) + E(z) e(t) $
    Shift the time index by $+k$:
    $ y(t+k) = F(z) / C(z) y(t) + (B(z) E(z)) / C(z) u(t+k-d) + E(z) e(t+k) $
    The term $E(z) e(t+k) = sum_(i=0)^(k-1) e_i e(t+k-i)$ contains only future noise terms ($e(t+1), dots, e(t+k)$) which are independent of all data up to time $t$. Thus, its optimal prediction is its expectation, which is $0$.
    The remaining terms depend only on past and present inputs/outputs.
    Therefore, the optimal predictor is:
    $ hat(y)(t+k|t) = F(z) / C(z) y(t) + (B(z) E(z)) / C(z) u(t+k-d) $
  ])

  #deriv([1-Step ARMA Predictor], [
    For $k=1$, the general ARMA predictor simplifies since $E(z) = 1$.
  ])

  #prf([1-Step ARMA Predictor], [
    From the Diophantine equation $C(z) = E(z) A(z) + z^(-k) F(z)$, setting $k=1$:
    Since $C(z)$ and $A(z)$ are monic (start with $1$), $E(z)$ must be $1$.
    $ C(z) = 1 dot A(z) + z^(-1) F(z) ==> z^(-1) F(z) = C(z) - A(z) $
    The predictor from data is $hat(y)(t+1|t) = F(z)/C(z) y(t)$. Shifting by $+1$ yields:
    $ hat(y)(t|t-1) = (z^(-1) F(z)) / C(z) y(t) = (C(z) - A(z)) / C(z) y(t) $
  ])

  #deriv([1-Step ARMAX Predictor], [
    The 1-step ahead ARMAX predictor incorporates the input term $u$.
  ])

  #prf([1-Step ARMAX Predictor], [
    Using the $k=1$ Diophantine result $E(z) = 1$ and $z^(-1) F(z) = C(z) - A(z)$ in the ARMAX predictor:
    $ hat(y)(t+1|t) = F(z)/C(z) y(t) + (B(z) E(z))/C(z) u(t+1-d) $
    $ hat(y)(t+1|t) = (C(z) - A(z))/C(z) y(t) + B(z)/C(z) u(t+1-d) $
  ])

  // ╔══════════════════════════════════════════════╗
  // ║  6. MODEL IDENTIFICATION                      ║
  // ╚══════════════════════════════════════════════╝
  = 6. Model Identification
  #hline()

  #deriv([Ordinary Least Squares (OLS) Formula], [
    Find the parameter vector $hat(theta)_N$ that minimizes the quadratic cost function:
    $ cal(J)_N (theta) = 1 / N sum_(t=1)^N (y(t) - phi(t)^TT theta)^2 $
  ])

  #prf([OLS Derivation], [
    Take the gradient of the cost function $cal(J)_N (theta)$ with respect to $theta$:
    $ pdv(cal(J)_N (theta), theta) = 1 / N sum_(t=1)^N pdv(, theta) (y(t) - phi(t)^TT theta)^2 $
    Using the chain rule:
    $ pdv(cal(J)_N (theta), theta) = 1 / N sum_(t=1)^N 2(y(t) - phi(t)^TT theta) dot (-phi(t)) = - 2 / N sum_(t=1)^N phi(t) (y(t) - phi(t)^TT theta) $
    Setting the gradient to the zero vector at $theta = hat(theta)_N$:
    $ - 2 / N sum_(t=1)^N phi(t) (y(t) - phi(t)^TT hat(theta)_N) = 0 $
    $ ==> sum_(t=1)^N phi(t) y(t) - (sum_(t=1)^N phi(t) phi(t)^TT) hat(theta)_N = 0 $
    $ ==> (sum_(t=1)^N phi(t) phi(t)^TT) hat(theta)_N = sum_(t=1)^N phi(t) y(t) $
    Assuming the information matrix is non-singular, multiply by its inverse:
    $ hat(theta)_N = [sum_(t=1)^N phi(t) phi(t)^TT]^(-1) sum_(t=1)^N phi(t) y(t) $
  ])

  #thm([Positive Definiteness of the LS Hessian], [
    The OLS cost function $cal(J)_N(theta)$ has a unique global minimum if the information matrix is positive definite.
  ])

  #prf([LS Hessian], [
    Differentiate the gradient vector $pdv(cal(J)_N(theta), theta)$ with respect to $theta$ to find the Hessian matrix:
    $ cal(H) = pdv(cal(J)_N (theta), theta, 2) = pdv(, theta) [ - 2 / N sum_(t=1)^N phi(t) y(t) + 2 / N sum_(t=1)^N phi(t) phi(t)^TT theta ] $
    $ cal(H) = 2 / N sum_(t=1)^N phi(t) phi(t)^TT $
    For any non-zero vector $x != 0$:
    $ x^TT cal(H) x = x^TT (2 / N sum_(t=1)^N phi(t) phi(t)^TT) x = 2 / N sum_(t=1)^N (x^TT phi(t)) (phi(t)^TT x) = 2 / N sum_(t=1)^N (phi(t)^TT x)^2 >= 0 $
    The sum of squares is strictly positive if the regressors $phi(t)$ span the parameter space (persistent excitation), which means there is no non-zero vector $x$ orthogonal to all $phi(t)$.
    Thus, $cal(H) succ 0$ (positive definite), proving that $hat(theta)_N$ is a unique minimum.
  ])

  #deriv([Newton & Quasi-Newton Update Laws], [
    Derive the update step for minimizing non-quadratic cost functions.
  ])

  #prf([Newton & Quasi-Newton], [
    Approximate $cal(J)_N(theta)$ locally at the current iterate $theta^((i))$ using a second-order Taylor expansion:
    $ nu(theta) = cal(J)_N(theta^((i))) + g^((i)T) (theta - theta^((i))) + 1/2 (theta - theta^((i)))^TT cal(H)^((i)) (theta - theta^((i))) $
    where $g^((i)) = pdv(cal(J)_N, theta)|_(theta^((i)))$ and $cal(H)^((i)) = pdv(cal(J)_N, theta, 2)|_(theta^((i)))$.
    The minimum of this quadratic approximation is found by setting its gradient to 0:
    $ pdv(nu(theta), theta) = g^((i)) + cal(H)^((i)) (theta - theta^((i))) = 0 ==> theta^((i+1)) = theta^((i)) - (cal(H)^((i)))^(-1) g^((i)) $
    For prediction error methods, the gradient is:
    $ g = 2/N sum_(t=1)^N epsilon(t) pdv(epsilon(t), theta) $
    The exact Hessian is:
    $ cal(H) = 2/N sum_(t=1)^N pdv(epsilon, theta) (pdv(epsilon, theta))^TT + 2/N sum_(t=1)^N epsilon(t) pdv(epsilon, theta, 2) $
    Neglecting the second-order derivative term $pdv(epsilon, theta, 2)$ yields the *Quasi-Newton* (Gauss-Newton) approximation:
    $ cal(H) approx 2/N sum_(t=1)^N pdv(epsilon, theta) (pdv(epsilon, theta))^TT $
    This approximation is always positive semi-definite, preventing divergence.
  ])

  #deriv([Prediction Error Gradient with Auxiliary Signals], [
    For ARMAX, compute $pdv(epsilon(t), theta)$ using filtered auxiliary signals.
  ])

  #prf([Gradient via Auxiliary Signals], [
    The prediction error is:
    $ epsilon(t) = A(z)/C(z) y(t) - B(z)/C(z) u(t-d) $
    Differentiate with respect to the AR parameters $a_i$:
    $ pdv(epsilon(t), a_i) = 1/C(z) pdv(A(z), a_i) y(t) $
    Since $A(z) = 1 - sum a_j z^(-j)$, we have $pdv(A(z), a_i) = -z^(-i)$:
    $ pdv(epsilon(t), a_i) = -1/C(z) y(t-i) = alpha(t-i) $
    Differentiate with respect to the exogenous parameters $b_i$:
    $ pdv(epsilon(t), b_i) = -1/C(z) pdv(B(z), b_i) u(t-d) = -1/C(z) u(t-d-i) = beta(t-i) $
    Differentiate with respect to the MA parameters $c_i$:
    $ pdv(epsilon(t), c_i) = pdv(, c_i) [C(z)^(-1) (A(z)y(t) - B(z)u(t-d))] $
    Using the identity $pdv(, c_i) C(z)^(-1) = -C(z)^(-2) pdv(C(z), c_i) = -C(z)^(-2) z^(-i)$:
    $ pdv(epsilon(t), c_i) = -C(z)^(-2) z^(-i) (A(z)y(t) - B(z)u(t-d)) = -1/C(z) z^(-i) epsilon(t) = gamma(t-i) $
    Thus, the gradient vector is formed by past samples of the auxiliary signals:
    $ pdv(epsilon(t), theta) = vec(alpha(t-1), dots.v, alpha(t-m), beta(t-d), dots.v, beta(t-d-p+1), gamma(t-1), dots.v, gamma(t-n)) $
  ])

  // ╔══════════════════════════════════════════════╗
  // ║  7. MODEL VALIDATION                          ║
  // ╚══════════════════════════════════════════════╝
  = 7. Model Validation
  #hline()

  #thm([PEM Parameter Convergence ($cal(S) in cal(M)$)], [
    If the true system $cal(S) in cal(M)(theta)$ (i.e. there exists $theta^0$ such that $cal(M)(theta^0) = cal(S)$), then PEM estimates converge to $theta^0$ as $N -> infinity$.
  ])

  #prf([PEM Parameter Convergence], [
    Decompose the prediction error $epsilon(t, theta)$ around the true parameter $theta^0$:
    $ epsilon(t, theta) = y(t) - hat(y)(t|t-1, theta) $
    Since $y(t) = hat(y)(t|t-1, theta^0) + e(t)$ where $e(t) ~ WN(0, lambda^2)$:
    $ epsilon(t, theta) = e(t) + [hat(y)(t|t-1, theta^0) - hat(y)(t|t-1, theta)] $
    Compute the expected squared error (theoretical cost):
    $ EE[epsilon(t, theta)^2] = EE[(e(t) + [hat(y)(t|t-1, theta^0) - hat(y)(t|t-1, theta)])^2] $
    $ = EE[e(t)^2] + EE[(hat(y)(t|t-1, theta^0) - hat(y)(t|t-1, theta))^2] + 2 EE[e(t) (hat(y)(t|t-1, theta^0) - hat(y)(t|t-1, theta))] $
    The cross-term expectation is $0$ because the white noise $e(t)$ is uncorrelated with past values of the process and inputs, which completely form the predictor difference.
    $ ==> EE[epsilon(t, theta)^2] = lambda^2 + EE[(hat(y)(t|t-1, theta^0) - hat(y)(t|t-1, theta))^2] >= lambda^2 $
    The second term is non-negative and is strictly 0 iff $theta = theta^0$ (under identifiability). Since PEM asymptotically minimizes the expected cost, $hat(theta)_N -> theta^0$ in probability.
  ])

  // ╔══════════════════════════════════════════════╗
  // ║  8. NON-PARAMETRIC IDENTIFICATION             ║
  // ╚══════════════════════════════════════════════╝
  = 8. Non-parametric Estimators
  #hline()

  #table(
    columns: (auto, 1fr, auto, auto),
    table.header([*Estimator*], [*Formula*], [*Corr.*], [*Cons.*]),
    [Sample mean], [$hat(mu)_N = 1/N sum_(t=1)^N y(t)$], [Yes], [Yes],
    [Sample cov.], [$hat(gamma)_N(tau) = 1/(N-|tau|) sum_(t=1)^(N-|tau|) (y(t)-hat(mu)_N)(y(t+|tau|)-hat(mu)_N)$], [Yes], [Yes],
    [Alt. cov.], [$hat(gamma)'_N(tau) = 1/N sum_(t=1)^(N-|tau|) (y(t)-hat(mu)_N)(y(t+|tau|)-hat(mu)_N)$], [Biased], [Yes],
    [Periodogram], [$hat(Gamma)_N^("per")(omega) = 1/N |sum_(t=1)^N y(t)e^(-j omega t)|^2$], [Asymp.], [*No*],
    [Sample spec. den.], [$hat(Gamma)_N(omega) = 1/(2 pi) sum_(tau=-(N-1))^(N-1) hat(gamma)_N(tau) e^(-j omega tau)$], [Asymp.], [*No*],
  )

  #thm([Unbiasedness of Sample Mean], [
    The sample mean estimator $hat(mu)_N = 1/N sum_(t=1)^N y(t)$ is unbiased.
  ])

  #prf([Unbiasedness of Sample Mean], [
    Take the expected value of the sample mean:
    $ EE[hat(mu)_N] = EE[1/N sum_(t=1)^N y(t)] = 1/N sum_(t=1)^N EE[y(t)] $
    Since $EE[y(t)] = mu$ is constant due to stationarity:
    $ EE[hat(mu)_N] = 1/N sum_(t=1)^N mu = 1/N dot N mu = mu $
  ])

  #thm([Consistency of Sample Mean], [
    The sample mean estimator is consistent for ergodic processes.
  ])

  #prf([Consistency of Sample Mean], [
    Compute the variance of $hat(mu)_N$:
    $ "Var"[hat(mu)_N] = "Var"[1/N sum_(t=1)^N y(t)] = 1/N^2 sum_(t_1=1)^N sum_(t_2=1)^N "Cov"[y(t_1), y(t_2)] $
    $ = 1/N^2 sum_(t_1=1)^N sum_(t_2=1)^N gamma(t_1 - t_2) $
    Letting $tau = t_1 - t_2$, group terms with the same lag $tau$:
    $ "Var"[hat(mu)_N] = 1/N sum_(tau=-(N-1))^(N-1) (1 - |tau|/N) gamma(tau) $
    For ergodic processes, $lim_(tau -> infinity) gamma(tau) = 0$. By Kronecker's lemma or absolute summability of $gamma(tau)$, the average of the terms vanishes as $N -> infinity$:
    $ lim_(N -> infinity) "Var"[hat(mu)_N] = 0 $
    Since it is unbiased and its variance goes to 0, the estimator is consistent.
  ])

  #thm([Unbiasedness of Sample Covariance], [
    The sample covariance estimator $hat(gamma)_N(tau) = 1 / (N - |tau|) sum_(t=1)^(N - |tau|) y(t) y(t+|tau|)$ is unbiased.
  ])

  #prf([Unbiasedness of Sample Covariance], [
    Assume without loss of generality $tau >= 0$. Take the expected value:
    $ EE[hat(gamma)_N(tau)] = EE[1 / (N - tau) sum_(t=1)^(N - tau) y(t) y(t+tau)] = 1 / (N - tau) sum_(t=1)^(N - tau) EE[y(t) y(t+tau)] $
    By stationarity, $EE[y(t) y(t+tau)] = gamma(tau)$:
    $ EE[hat(gamma)_N(tau)] = 1 / (N - tau) sum_(t=1)^(N - tau) gamma(tau) = 1 / (N - tau) dot (N - tau) gamma(tau) = gamma(tau) $
  ])

  #thm([Consistency of Sample Covariance], [
    The sample covariance estimator is consistent for ergodic processes.
  ])

  #prf([Consistency of Sample Covariance], [
    For ergodic processes where $gamma(tau) -->_(tau -> infinity) 0$:
    $ "Var"[hat(gamma)_N(tau)] = 1 / (N-tau)^2 sum_(t_1, t_2) "cov"[y(t_1) y(t_1+tau), y(t_2) y(t_2+tau)] $
    As $N -> infinity$, the variance converges to $0$. Since the estimator is unbiased and its variance goes to $0$, it is consistent.
  ])

  #thm([Asymptotic Correctness of Spectral Estimator], [
    The sample spectral density $hat(Gamma)_N (omega)$ is asymptotically correct.
  ])

  #prf([Asymptotic Correctness], [
    The sample spectral density is:
    $ hat(Gamma)_N (omega) = 1 / (2 pi) sum_(tau = -(N - 1))^(N - 1) hat(gamma)_N (tau) e^(-j omega tau) $
    Take expectations on both sides:
    $ EE[hat(Gamma)_N (omega)] = 1 / (2 pi) sum_(tau = -(N - 1))^(N - 1) EE[hat(gamma)_N (tau)] e^(-j omega tau) = 1 / (2 pi) sum_(tau = -(N - 1))^(N - 1) gamma(tau) e^(-j omega tau) $
    As $N -> infinity$, the finite sum converges to the infinite Fourier sum, which is the definition of the true spectral density $Gamma(omega)$ (assuming $gamma(tau)$ is absolutely summable):
    $ lim_(N -> infinity) EE[hat(Gamma)_N (omega)] = Gamma(omega) $
  ])

]
