#import "../../../lib.typ": *

= Worked Problems

#example("Problem 1")[
  Evaluate $lim_(x -> 3) (x^2 - 9) / (x - 3)$.

  #solution[
    Factor the numerator: $x^2 - 9 = (x - 3)(x + 3)$. For $x != 3$ the
    quotient equals $x + 3$, so
    $ lim_(x -> 3) (x^2 - 9) / (x - 3) = lim_(x -> 3) (x + 3) = 6. $
  ]
]

#example("Problem 2")[
  Evaluate $lim_(x -> 0) (sqrt(x + 4) - 2) / x$.

  #solution[
    Multiply by the conjugate:
    $ (sqrt(x + 4) - 2) / x dot (sqrt(x + 4) + 2) / (sqrt(x + 4) + 2)
      = x / (x (sqrt(x + 4) + 2)) = 1 / (sqrt(x + 4) + 2), $
    which tends to $1 / 4$ as $x -> 0$.
  ]
]

== Checking Numerically

A value table makes the approach visible:

#block(breakable: false)[
  #data.value-table(
    variable: $x$,
    func: $(x^2 - 9) / (x - 3)$,
    values: (2.9, 2.99, 3.01, 3.1),
    results: (5.9, 5.99, 6.01, 6.1),
  )
]
