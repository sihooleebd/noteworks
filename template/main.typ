// =====================================================
// NOTEWORTHY - Document entry point
// =====================================================
// Compile with: typst compile main.typ
//
// This file IS your book: configure it with the noteworthy show
// rule, then declare the structure with #cover / #preface / #toc /
// #chapter / #page, keeping one file per page under content/.
// Chapter and page numbers (and the TOC) follow document order
// automatically - insert, remove, or reorder freely.

#import "@preview/noteworks:0.2.0": *

#show: noteworthy.with(
  title: "Noteworthy Framework",
  subtitle: "Examples & Documentation",
  authors: ("Lee Sihoo", "Lee Hojun"),
  affiliation: "Noteworthy",
  theme: "aether", // any name from the built-in schemes
)

#cover()

#preface[
  Welcome to the *Noteworthy Framework*. This document serves as both a demonstration of the framework's capabilities and a reference for its features.

  #v(1.5em)

  = About Noteworthy

  #v(0.5em)

  Noteworthy is a modular framework for creating beautiful educational documents in Typst. It provides a comprehensive set of tools for:

  - *Structured Layouts*: Automated chapters, sections, and covers.
  - *Themed Components*: Pre-styled blocks for definitions, theorems, examples, and more.
  - *Advanced Plotting*: Integrated 2D and 3D plotting capabilities.
  - *Customizable Themes*: A robust theming engine with multiple built-in presets.

  #v(1.5em)

  = Using This Guide

  #v(0.5em)

  Each section of this document demonstrates a specific module of the framework. You can find the source code for these examples in the `content/` directory, which serves as a practical reference for your own documents.
]

#toc()

#chapter("Architecture & Modules", summary: "Understanding Noteworthy's modular structure and file organization.")
#page("Introduction")[#include "content/0/1.typ"]
#page("File Structure")[#include "content/0/2.typ"]

#chapter("Block Module", summary: "Semantic content blocks for educational documents.")
#page("Block Fundamentals")[#include "content/1/1.typ"]
#page("All Block Types")[#include "content/1/2.typ"]

#chapter("Shape Module", summary: "2D geometric primitives: points, lines, circles, polygons.")
#page("Points & Lines")[#include "content/2/1.typ"]
#page("Circles & Polygons")[#include "content/2/2.typ"]
#page("Intersections & Constructions")[#include "content/2/3.typ"]

#chapter("Graph Module", summary: "Functions, vectors, and calculus operations.")
#page("Function Plotting")[#include "content/3/1.typ"]
#page("Vectors")[#include "content/3/2.typ"]

#chapter("Canvas Module", summary: "Plotting canvases for rendering shapes and graphs.")
#page("Cartesian Canvas")[#include "content/4/1.typ"]
#page("Polar & Trig Canvas")[#include "content/4/2.typ"]
#page("3D Space Canvas")[#include "content/4/3.typ"]

#chapter("Data Module", summary: "Data visualization: tables, series, and curves.")
#page("Tables")[#include "content/5/1.typ"]
#page("Data Series & CSV")[#include "content/5/2.typ"]
#page("Smooth Curves")[#include "content/5/3.typ"]

#chapter("Cover Module", summary: "Document covers and title pages.")
#page("Cover Templates")[#include "content/6/1.typ"]

#chapter("Layout Module", summary: "Page layouts, outlines, and configuration.")
#page("Layout & Config")[#include "content/7/1.typ"]

#chapter("Combi Module", summary: "Combinatorics visualizations: permutations, combinations, and counting.")
#page("Combinatorics Visualizations")[#include "content/8/1.typ"]

#chapter("Trees Module", summary: "Visualizations for hierarchical data structures.")
#page("Trees and Hierarchies")[#include "content/9/1.typ"]

#chapter("CS & Algorithms", summary: "Visualizations for data structures and algorithms.")
#page("CS Data Structures")[#include "content/10/1.typ"]
#page("Algorithms")[#include "content/10/2.typ"]

#chapter("Timeline Module", summary: "Chronological event timelines for notes.")
#page("Timeline Examples")[#include "content/11/1.typ"]
