#import "../../../lib.typ": *

= The Derivative

#definition("Derivative")[
  The derivative of $f$ at $x$ is the limit of the difference quotient
  $ f'(x) = lim_(h -> 0) (f(x + h) - f(x)) / h, $
  when it exists. Geometrically it is the slope of the tangent line.
]

#theorem("Power Rule")[
  For any integer $n >= 1$: $ dif / (dif x) x^n = n x^(n - 1). $
]

#proof[
  For $n = 2$: expanding the difference quotient,
  $ ((x + h)^2 - x^2) / h = (2 x h + h^2) / h = 2 x + h -> 2 x $
  as $h -> 0$. The general case follows by the binomial theorem.
]

== Tangents in Action

The cubic $f(x) = x^3 - 3x$ and its derivative $f'(x) = 3x^2 - 3$. The
derivative crosses zero exactly where the cubic has flat tangents:

#canvas.cartesian-canvas(
  x-domain: (-3, 3),
  y-domain: (-4, 6),
  x-tick: 1,
  y-tick: 2,
  graph.graph(x => x * x * x - 3 * x, domain: (-2.2, 2.2), label: $f$),
  graph.graph(x => 3 * x * x - 3, domain: (-1.7, 1.7), label: $f'$),
)

#note("Reading the Plot")[
  At $x = plus.minus 1$ the derivative vanishes — the cubic's local
  maximum and minimum.
]
