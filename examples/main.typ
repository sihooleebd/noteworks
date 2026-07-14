// =====================================================
// EXAMPLE - A small calculus notes book
// =====================================================
// This example lives inside the package repo, so it imports the
// package entrypoint RELATIVELY (../lib.typ) instead of
// "@preview/noteworks:0.2.0" - it compiles from a fresh clone with
// no package installation and never needs a version bump.
//
// Compile from the package root:
//   typst compile --root . examples/main.typ examples/calculus.pdf
//
// (--root is needed so ../lib.typ stays inside the project root.)

#import "../lib.typ": *

#show: noteworthy.with(
  title: "Calculus I",
  subtitle: "Lecture Notes",
  authors: ("Example Author",),
  affiliation: "Noteworthy",
  theme: "nord",
)

#cover()

#preface[
  These notes accompany a first course in differential calculus. Each
  chapter pairs the theory with worked problems - solutions are shown
  inline (set `show-solution: false` in the `noteworthy` show rule of
  `main.typ` to produce a problems-only edition).
]

#toc()

#chapter("Limits", summary: "The limit concept, computation rules, and first problems.")
#page("The Limit")[#include "content/1/1.typ"]
#page("Limit Problems")[#include "content/1/2.typ"]

#chapter("Derivatives", summary: "The derivative as a limit, differentiation rules, and tangent lines.")
#page("The Derivative")[#include "content/2/1.typ"]
