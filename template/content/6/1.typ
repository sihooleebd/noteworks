#import "@preview/noteworks:0.2.0": *

= Cover Templates

The Cover module provides document covers and title pages.

== Main Cover

#definition("cover")[
  The main document cover, shown at the beginning. Write `#cover()` in
  `main.typ`; it uses the document configuration automatically.
]

#note("Configuration")[
  Cover content comes from the `noteworthy` show rule in `main.typ`:
  ```typst
  #show: noteworthy.with(
    title: "Your Document Title",
    subtitle: "Optional Subtitle",
    authors: ("Author 1", "Author 2"),
    affiliation: "Your Institution",
  )
  ```
]

== Chapter Cover

#definition("chapter")[
  Shown at the start of each chapter. Declared in `main.typ`:
  ```typst
  #chapter("Chapter Title", summary: "Brief chapter description.")
  ```
  Chapter numbers follow document order automatically.
]

== Preface

#definition("preface")[
  Introduction page shown after the cover. Pass the text as the body:
  ```typst
  #preface[Welcome to my notes...]
  ```
]

== Page Title

#definition("page")[
  Individual page headers. Each page declares its title in `main.typ`:
  ```typst
  #page("Page Title")[#include "content/1/1.typ"]
  ```
]

== Display Controls

The front matter is explicit: write `#cover()`, `#preface[..]`, and
`#toc()` in `main.typ` — or leave any of them out. The theme is set by
the `theme` option of the `noteworthy` show rule (e.g., "noteworthy-dark").
