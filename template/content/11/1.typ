#import "@preview/noteworks:0.2.0": *

= Timeline Module

The timeline module creates visual timelines for chronological events, processes, and milestones.

== Basic Usage

Create events with `timeline.event()` and display with `timeline.timeline-figure()`:

#timeline.timeline-figure((
  timeline.event("1969", "Moon Landing"),
  timeline.event("1989", "Fall of Berlin Wall"),
  timeline.event("2000", "Y2K"),
))

== With Descriptions

Add descriptions for more context:

#timeline.timeline-figure((
  timeline.event("1776", "Declaration of Independence", description: "13 colonies declare freedom"),
  timeline.event("1789", "Constitution Ratified", description: "Bill of Rights added 1791"),
  timeline.event("1861", "Civil War Begins", description: "Lasted until 1865"),
))

== Highlighting Events

Mark important events with `highlight: true`:

#timeline.timeline-figure((
  timeline.event("Phase 1", "Research"),
  timeline.event("Phase 2", "Development", highlight: true),
  timeline.event("Phase 3", "Testing"),
  timeline.event("Phase 4", "Launch"),
))

== Horizontal Layout

Use `direction: "horizontal"` for compact display:

#timeline.timeline-figure(
  (
    timeline.event("Jan", "Start"),
    timeline.event("Mar", "Milestone 1"),
    timeline.event("Jun", "Milestone 2"),
    timeline.event("Dec", "Complete"),
  ),
  direction: "horizontal",
)
