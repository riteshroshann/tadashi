// Pages 2+: the engineering spec. Included from build-spec.typ.
#let mute = rgb("#5f6368")
#let accent = rgb("#0284c7")

#set page(margin: (left: 22mm, right: 22mm, top: 18mm, bottom: 16mm),
  footer: context [
    #set text(size: 7.6pt, fill: mute)
    Product · engineering spec v1.0 #h(1fr) #counter(page).display()
  ])
#set text(size: 10.5pt)
#set par(leading: 0.72em, spacing: 1em, justify: false)
#show heading.where(level: 1): it => block(above: 34pt, below: 10pt, sticky: true)[
  #text(size: 8.2pt, tracking: 0.09em, fill: accent, weight: "medium", upper[Section #counter(heading).display()]) \
  #text(size: 17pt, weight: "medium", it.body)
]
#show heading.where(level: 2): it => block(above: 16pt, below: 6pt, sticky: true, text(size: 11pt, weight: "medium", it.body))
#set heading(numbering: "1.1")
#set enum(spacing: 0.75em)
#set list(spacing: 0.75em)
#show list: it => block(breakable: false, it)
#show enum: it => block(breakable: false, it)
#let spec-table(cols, ..cells) = block(breakable: false, table(columns: cols, stroke: none, inset: (x: 0pt, y: 4.6pt), column-gutter: 14pt, ..cells))

#text(size: 8.2pt, tracking: 0.08em, fill: mute, upper[Engineering spec · decided Date · owner Author Name])
#v(2pt)
#text(size: 22pt, weight: "medium")[Product, v1.0.0]
#v(2pt)
#text(size: 11pt, style: "italic")[What we ship on the date, how it is built, and how we know it works.]

= Summary
Two bold-led paragraphs: what we build and which system stays the record.

== Goals for v1
- *Item:* one plain sentence.

== Non-goals for v1
- *Item:* one plain sentence.

= Product spec
Users, flows, the exception path.

== Functional requirements
- *Item:* one plain sentence.

== Non-functional requirements
- *Item:* one plain sentence.

= Architecture

== Components
#spec-table((42mm, 1fr),
  [*Component*], [What it runs on and what it owns.],
)

== Trust boundaries
+ *A to B:* how the call is authenticated.

= Integration contract
Calls per step, rate budget, error codes and what we do for each, rules the gateway enforces.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)

= Data model
One row per table; say what is never stored.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)

= State machine
One row per state with its exits.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)

= Internal API
One row per endpoint.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)

= Security and privacy
Bold-led list: identity data, secrets, encryption, access, logs, the law.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)

= Observability
One row per signal with its alert threshold.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)

= Testing
Unit, contract, end to end, on site; then the repository layout.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)

= Release plan
One row per milestone with its exit check.

== Go or no-go checklist
- *Item:* one plain sentence.

== Rollback
- *Item:* one plain sentence.

= Release notes · v1.0.0
Planned and live dates.

== New
- *Item:* one plain sentence.

== Known limitations
- *Item:* one plain sentence.

== Requires
- *Item:* one plain sentence.

= After the release
One row per later version.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)

= Risks
One row per risk with its mitigation.

#spec-table((42mm, 1fr),
  [*Row*], [One or two plain sentences.],
)
