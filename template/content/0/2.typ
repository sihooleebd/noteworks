#import "@preview/noteworks:0.2.0": *

= File Structure

Understanding the project layout helps you navigate and extend Noteworthy.

== Project Root

#notation("Directory Legend")[
  - 📁 = Directory
  - 📄 = File
]

```
my-notes/                # Your project: just two things
├── 📄 main.typ          # Your book: config + structure
└── 📁 content/          # Your document pages
    └── 0/, 1/, 2/...    # One folder per chapter
```

Both `main.typ` and every content file import the Noteworthy package;
configuration lives in the `#show: noteworthy.with(...)` rule in `main.typ`.

== Inside the Package

The package itself (`@preview/noteworks`) is organized as:

#definition("templater.typ")[
  The single entry point that re-exports all modules. Importing the package gives you everything.
]

#definition("core/")[
  Core utilities shared across all modules:
  - `setup.typ` — Configuration state and theme access
  - `init.typ` — The `noteworthy` show rule
  - `scheme.typ` — Color scheme management
  - `book.typ` — Document assembly: `#chapter` and `#page`
]

#definition("module/")[
  Feature modules, each in its own folder with a `mod.typ` entry point:
  - `core/block/`, `core/cover/`, `core/layout/` — Always enabled
  - `canvas/`, `combi/`, `data/`, `dsa/`, `graph/`, `shape/`, `timeline/`, `trees/` — Optional, imported as qualified namespaces (e.g. `canvas.cartesian-canvas`)
]

== Module Pattern

Each module follows the same pattern:

#example("Module Structure")[
  ```
  module/core/block/
  ├── mod.typ      # Entry point (exports themed wrappers)
  └── block.typ    # Implementation
  ```

  The `mod.typ` file imports the implementation, applies theming, and exports ready-to-use functions.
]
