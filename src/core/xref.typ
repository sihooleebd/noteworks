// =====================================================
// CROSS-REFERENCES AND BLOCK NUMBERING
// =====================================================
//
// Noteworthy builds a book one page at a time and merges the PDFs, so a
// label on another page is not in the document Typst is looking at, and its
// xref.typ has to be fed a label map by the build.  Noteworks compiles the
// whole book at once, so none of that is needed: a labelled block is an
// ordinary Typst label, `@label' finds it with a query, and the link is a
// real one.
//
// What is kept is what a reference *reads* -- "Theorem 3" on the page it
// sits on, "Theorem 3 in Chapter 02.01" from anywhere else -- and the
// numbering scopes that decide how much of that address a block prints on
// its own.  Every accessor here is context-only.

#import "setup.typ": nw-config, nw-theme, format-chapter-id, format-page-id

// -----------------------------------------------------
// Where we are
// -----------------------------------------------------
//
// book.typ marks every chapter cover with <chapter-cover> and every page
// with <nw-page>, so the position of anything is a matter of counting the
// anchors before it.  `offset' is for the page title, which is laid out
// before its own page's anchor and so has to count itself by hand.

#let nw-position(offset: 0) = {
  let chapters = query(selector(<chapter-cover>).before(here()))
  let total-ch = query(<chapter-cover>).len()
  let ch-n = chapters.len()
  let pages = if ch-n == 0 {
    query(selector(<nw-page>).before(here()))
  } else {
    query(selector(<nw-page>).after(chapters.last().location()).before(here()))
  }
  let pg-n = pages.len() + offset
  // Sibling count only drives the zero-pad width of the page part.
  let siblings = if ch-n == 0 {
    query(<nw-page>).len()
  } else {
    let later = query(selector(<chapter-cover>).after(here()))
    if later.len() > 0 {
      query(selector(<nw-page>).after(chapters.last().location()).before(later.first().location())).len()
    } else {
      query(selector(<nw-page>).after(chapters.last().location())).len()
    }
  }
  (
    ch: str(ch-n),
    pg: str(pg-n),
    cid: if ch-n == 0 { "" } else { format-chapter-id(ch-n, total-ch) },
    pid: if pg-n == 0 { "" } else { format-page-id(str(ch-n) + "." + str(pg-n), siblings, total-ch) },
  )
}

// -----------------------------------------------------
// The reference rule
// -----------------------------------------------------

// The colour the scheme gives a block, so a reference to one reads in the
// same colour its heading does.  Blocks are keyed by name in the scheme and
// by `lower(title)' everywhere else -- the same thing for every block that
// ships, but looked up both ways so a renamed title does not silently lose
// its colour.
#let _kind-color(kind) = {
  if kind == none { return none }
  let blocks = nw-theme().at("blocks", default: (:))
  if kind in blocks { return blocks.at(kind).at("stroke", default: none) }
  let hit = none
  for (name, cfg) in blocks {
    if hit == none and lower(cfg.at("title", default: "")) == kind {
      hit = cfg.at("stroke", default: none)
    }
  }
  hit
}

// A block publishes a labelled metadata element carrying both readings of
// a reference to it (see `nw-caption'), so resolving `@label' is reading it
// back.  Anything else that is labelled -- an equation, a heading, a figure
// -- Typst numbers and links perfectly well on its own.
#let xref-rule = it => context {
  let key = str(it.target)
  let hits = query(it.target)
  let entry = if hits.len() == 0 { none } else {
    let v = hits.first()
    if v.func() == std.metadata and type(v.value) == dictionary and "same" in v.value { v.value } else { none }
  }
  if entry != none {
    // On the page its target is on, naming that page again adds nothing:
    // "Theorem 1" reads better than "Theorem 1 in Chapter 08.01" three
    // lines below the theorem itself.
    let here-now = nw-position()
    let same-page = entry.ch == here-now.ch and entry.pg == here-now.pg
    let body = if same-page { entry.same } else { entry.full }
    let col = _kind-color(entry.at("kind", default: none))
    link(it.target, if col == none { body } else { text(fill: col, body) })
  } else if hits.len() > 0 {
    it
  } else {
    // Show it rather than failing the compile: a typo should be findable in
    // the PDF, not fatal three pages earlier.
    text(fill: red)[?#key]
  }
}

// -----------------------------------------------------
// Block numbering
// -----------------------------------------------------

#let _block-counter(kind) = counter("nw-block-" + kind)

// The number a block prints carries exactly what its own scope does not make
// obvious.  Restarting per page, the count alone is unambiguous on that page,
// so "Theorem 1" is right and "Theorem 8.1.1" is noise.  Restarting per
// chapter, the page has to say which page; never restarting, the chapter too.
// A reference adds the rest of the address, since it is read from elsewhere.
#let _scoped-number(n, loc, c) = {
  if c.block-numbering == "document" { loc.ch + "." + loc.pg + "." + str(n) }
  else if c.block-numbering == "chapter" { loc.pg + "." + str(n) }
  else { str(n) }
}

// The address a reference carries when it is read from another page.  Under
// document numbering the number is already the whole address; under chapter
// numbering the page has to be named; a block-local number -- a solution
// outside any block -- says nothing about where to look, so it always names
// the page.
#let _address(loc, scoped, numbered, c) = {
  if c.ref-format == "number-only" { "" }
  else if scoped and c.block-numbering == "document" and numbered { "" }
  else if scoped and c.block-numbering == "chapter" {
    if loc.cid != "" { " in " + c.chapter-name + " " + loc.cid } else { "" }
  } else if loc.pid != "" { " in " + c.chapter-name + " " + loc.pid } else { "" }
}

// Both readings of a reference to this block: `same' for a reference on the
// same page, `full' with the address for anywhere else.
#let _entry(kind, title, given, numbered, loc) = {
  let c = nw-config()
  let num = if not numbered or not c.number-blocks { none } else {
    let n = if given == auto { _block-counter(kind).get().at(0) } else { given }
    _scoped-number(n, loc, c)
  }
  let head = upper(kind.at(0)) + kind.slice(1)
  let base = if num != none { head + " " + num } else if title != "" {
    head + " \"" + title + "\""
  } else { head }
  // The kind rides along so a reference can be drawn in the colour the
  // scheme gives that block, the same one its own heading uses.
  (same: base, full: base + _address(loc, true, num != none, c),
   ch: loc.ch, pg: loc.pg, kind: kind)
}

// Counters restart on every page, whatever the numbering scope.  The scope
// chooses how much of the address the number carries, not where counting
// restarts: "8.2.1" already says chapter 8, page 2.  book.typ calls this at
// the top of every page.
#let nw-page-start() = context {
  for kind in nw-theme().blocks.keys() {
    _block-counter(lower(kind)).update(0)
  }
  counter("nw-sol-page").update(0)
}

// -----------------------------------------------------
// Which block are we inside?
// -----------------------------------------------------
//
// A solution counts within the block containing it, so something has to say
// what "containing" means.  A block declares its extent: wrapping the body
// pushes an id for the duration of that body and pops it afterwards, which
// makes the innermost open block the last entry on the stack -- the
// definition of "inside", and correct however deeply blocks nest.

#let _block-uid = counter("nw-block-uid")
#let nw-block-stack = state("nw-block-stack", ())

// Wrap the body of a block, so everything within it counts as inside.
#let nw-in-block(body, kind: none, title: "", given: auto, numbered: true) = {
  _block-uid.step()
  context {
    let id = _block-uid.get().at(0)
    // Carries how this block reads, so a solution inside can name it.  Built
    // from the same ingredients the heading used rather than handed across in
    // a state, which is what keeps this out of a cycle.
    let cap = if kind == none { none } else {
      _entry(kind, title, given, numbered, nw-position())
    }
    nw-block-stack.update(s => s + ((id: id, caption: cap),))
    body
    // Kept for the sake of tooling that reads Noteworthy's marks; Noteworks
    // itself only needs the pop.
    [#std.metadata((t: "block-end")) <nw-mark>]
    nw-block-stack.update(s => s.slice(0, -1))
  }
}

// The number a solution prints: its position within the block it is in, or
// within the page when it is in no block at all.
#let nw-solution-number(name: none, given: auto) = context {
  let stack = nw-block-stack.get()
  let parent = if stack.len() > 0 { stack.last() } else { none }
  let c = counter("nw-sol-" + if parent != none { str(parent.id) } else { "page" })
  // Steps even for a hand-numbered solution, exactly as a block's counter
  // does: the number takes a slot rather than stepping aside from one.
  c.step()
  context {
    let n = if given == auto { c.get().at(0) } else { given }
    let loc = nw-position()
    let base = "Solution " + str(n)
    // "Solution 2" counts within its block, so on its own it picks out
    // nothing.  Naming the block is what makes it an address.
    let entry = if parent != none and parent.caption != none {
      (same: base + " of " + parent.caption.same,
       full: base + " of " + parent.caption.full)
    } else {
      (same: base, full: base + _address(loc, false, true, nw-config()))
    }
    let entry = (..entry, ch: loc.ch, pg: loc.pg, kind: "solution")
    if name != none { [#std.metadata((label: name, ..entry))#label(name)] }
    [#n]
  }
}

// The number this block should print, or none when numbering is off.
// GIVEN replaces the counted part; the counter still advances, so a block
// numbered by hand occupies its slot rather than making the next one repeat.
#let nw-block-number(kind, given: auto) = context {
  if not nw-config().number-blocks { return none }
  _block-counter(kind).step()
  context {
    let n = if given == auto { _block-counter(kind).get().at(0) } else { given }
    _scoped-number(n, nw-position(), nw-config())
  }
}

// What a reference to this block reads.  The block publishes it itself, as
// a metadata element that carries the user's label: that element is what
// `@label' queries and what the link lands on, so it sits in the heading.
// Reads the counter rather than stepping it -- `nw-block-number' has already
// stepped it for this block, and the value stands until the next one steps.
#let nw-caption(name, kind, title, given, numbered: true) = {
  if name == none { return none }
  context {
    let entry = _entry(kind, title, given, numbered, nw-position())
    [#std.metadata((label: name, ..entry))#label(name)]
  }
}

// Noteworthy links a block through a URI marker the build rewrites after the
// PDFs are merged.  Here the caption's own label is the destination, so the
// heading needs nothing wrapped around it.
#let nw-anchor(name, body) = body

// What a reference to this block should read: "Theorem 8.3".
#let nw-block-caption(title, number) = {
  if number == none { title } else { [#title #number] }
}
