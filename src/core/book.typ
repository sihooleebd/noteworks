// =====================================================
// BOOK - Explicit document assembly
// =====================================================
// The document entry point declares its own structure:
//
//   #show: noteworthy.with(title: "My Notes", theme: "aether")
//
//   #cover()
//   #preface[Welcome!]
//   #toc()
//
//   #chapter("Chapter Title", summary: [One-line description.])
//   #page("Page Title")[#include "content/1/1.typ"]
//   #page("Another Page")[#include "content/1/2.typ"]
//
// Chapter and page numbers are derived from document order:
// every chapter cover emits a <chapter-cover> anchor and every
// page emits a <nw-page> anchor, so inserting or reordering
// entries renumbers everything (including the TOC) automatically.

#import "setup.typ": format-chapter-id, format-page-id, nw-config
#import "xref.typ": nw-position, nw-page-start
#import "../module/core/cover/mod.typ": chapter-cover, project

#let chapter(title, summary: none) = {
  chapter-cover(
    number: context {
      // The cover's own anchor sits above this text, so the count of
      // preceding anchors is this chapter's 1-based ordinal.
      let n = query(selector(<chapter-cover>).before(here())).len()
      let total = query(<chapter-cover>).len()
      nw-config().chapter-name + " " + format-chapter-id(n, total)
    },
    title: title,
    summary: summary,
  )
}

#let page(title, body) = {
  show: project.with(
    number: context {
      // Renders in the title block, before this page's own <nw-page>
      // anchor, so the position has to count this page by hand.
      nw-config().chapter-name + " " + nw-position(offset: 1).pid
    },
    title: title,
  )
  [#std.metadata((title: title)) <nw-page>]
  // Block counters restart on every page; see xref.typ.
  nw-page-start()
  body
}
