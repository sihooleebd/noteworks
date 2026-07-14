#import "../../../lib.typ": *

= What is a Limit?

The limit describes the value a function approaches as its input approaches some point — whether or not the function is defined there.

#definition("Limit")[
  We write
  $ lim_(x -> a) f(x) = L $
  if $f(x)$ can be made arbitrarily close to $L$ by taking $x$ sufficiently close (but not equal) to $a$.
]

#note("Intuition")[
  The limit is about the _journey_, not the destination: it ignores the value $f(a)$ itself and only watches the approach.
]

== Limit Laws

#theorem("Limit Laws")[
  If $lim_(x -> a) f(x) = L$ and $lim_(x -> a) g(x) = M$, then:
  - $lim_(x -> a) (f(x) + g(x)) = L + M$
  - $lim_(x -> a) f(x) g(x) = L M$
  - $lim_(x -> a) f(x) / g(x) = L / M$ provided $M != 0$
]

== A Graphical View

The sine function approaches $0$ as $x -> 0$, squeezed between $y = x$ and $y = -x$ near the origin:

#canvas.trig-canvas(
  width: 10cm,
  graph.graph(x => calc.sin(x), domain: (-calc.pi, calc.pi), label: $sin(x)$),
  graph.graph(x => x, domain: (-calc.pi, calc.pi), label: $x$),
)

#example("Reading the Graph")[
  Both curves pass through the origin with the same slope — a first hint
  that $lim_(x -> 0) sin(x) / x = 1$.
]
