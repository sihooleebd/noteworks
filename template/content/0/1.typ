#import "@preview/noteworks:0.2.0": *

= Welcome to Noteworthy

Noteworthy is a powerful Typst framework for creating beautiful educational documents with rich content blocks and visualization tools.

== What is Noteworthy?
#definition("Noteworthy")[
  A modular Typst template system designed for creating professional educational materials, textbooks, and technical documentation.
]


== Key Features

#note("Modular Architecture")[
  Noteworthy is organized into modules, each handling a specific aspect of document creation:

  - *Block* — Semantic content containers (definitions, theorems, proofs)
  - *Cover* — Document covers and title pages
  - *Layout* — Page layouts and table of contents
  - *Shape* — 2D geometric primitives (points, lines, circles)
  - *Graph* — Functions, vectors, and calculus operations
  - *Canvas* — Rendering canvases for plots and visualizations
  - *Data* — Tables, data series, and curve interpolation
  - *Combi* — Combinatorics visualizations
  - *DSA* — Data structures and algorithms
  - *Trees* — Hierarchical data structures
  - *Timeline* — Chronological event timelines
]

== How to Use This Guide

This documentation is organized by module — each chapter of this book demonstrates one module. The table of contents mirrors the `#chapter` and `#page` declarations in `main.typ`.

#theorem("Getting Started")[
  Every content file starts with one import:
  ```typst
  #import "@preview/noteworks:0.2.0": *
  ```
  This single import gives you access to all modules.
]
