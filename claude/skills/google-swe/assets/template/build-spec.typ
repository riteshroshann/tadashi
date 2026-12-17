#let ink = rgb("#202124")
#let mute = rgb("#5f6368")
#let accent = rgb("#0284c7")
#set document(title: "Product: build spec", author: "Author Name")
#set page(paper: "a4", margin: (left: 18mm, right: 18mm, top: 14mm, bottom: 11mm))
#set text(font: "Google Sans", size: 10.5pt, fill: ink, lang: "en")
#set par(leading: 0.72em, spacing: 0.95em, justify: false)
#show link: it => text(fill: accent, it)
#show strong: set text(weight: "medium")
#show raw: set text(font: "JetBrains Mono", size: 9.3pt)
#let label(t) = block(above: 20pt, below: 7pt, text(size: 8.6pt, tracking: 0.09em, fill: accent, weight: "medium", upper(t)))
#let head(t) = text(fill: mute, size: 8.4pt, tracking: 0.06em, upper(t))
#let lyr(t) = text(weight: "medium", t)
#let gh(repo) = box(link("https://github.com/" + repo, repo.split("/").last()))
#let step(n, t) = box[#text(fill: accent, weight: "medium")[#n] #t]
#set enum(numbering: n => text(fill: accent, weight: "medium")[#n], spacing: 0.55em, body-indent: 4pt, indent: 0pt)
#set list(marker: text(fill: accent)[–], spacing: 0.55em, body-indent: 4pt, indent: 0pt)

#page(margin: (left: 24mm, right: 24mm, top: 30mm, bottom: 24mm))[
  #text(size: 9pt, tracking: 0.12em, fill: mute, upper[Company for Client · Build spec v1])
  #v(1fr)
  #block(width: 100%, text(size: 44pt, weight: "medium", tracking: -0.02em, hyphenate: false)[#set par(leading: 0.3em); The software behind the product])
  #v(14pt)
  #block(width: 70%, text(size: 13pt, fill: mute)[#set par(leading: 0.6em); One sentence on what it is and who it serves. A short brief, then the engineering spec for the first release on its date.])
  #v(1.4fr)
  #text(size: 11pt)[Author Name] \
  #text(size: 10pt, fill: mute)[Date]
]

#grid(columns: (1fr, auto), align: (left + bottom, right + bottom),
  text(size: 8.2pt, tracking: 0.08em, fill: mute, upper[Build spec · Product · v1 for the first release]),
  text(size: 8.4pt, fill: mute)[Author Name · Date])
#v(4pt)
#text(size: 26pt, weight: "medium", tracking: -0.01em)[The product: what does what]
#v(2pt)
#text(size: 12pt)[*How it works.* About 100 words, end to end: who arrives, what they do step by step, what staff or the system do, which system stays the record, and what stays manual for now.]
#v(4pt)
#text(size: 12pt)[#text(fill: accent, weight: "medium")[Open to change:] *decision* (current choice, alternative) · *decision* (current choice, alternative).]

#label[What each part does]
#table(columns: (37mm, 1fr, 43mm), stroke: none, inset: (x: 0pt, y: 3.4pt), column-gutter: 12pt,
  head[Part], head[Does], head[Built from],
  [#lyr[Part] \ #text(size: 9.4pt, fill: mute)[Where it runs]], [What it does, in one or two plain sentences.], [Libraries, with #gh("owner/repo") links],
  [#lyr[Part] \ #text(size: 9.4pt, fill: mute)[Where it runs]], [What it does, in one or two plain sentences.], [Libraries, with #gh("owner/repo") links],
  [#lyr[Part] \ #text(size: 9.4pt, fill: mute)[Where it runs]], [What it does, in one or two plain sentences.], [Libraries, with #gh("owner/repo") links],
)

#pagebreak()
#grid(columns: (1fr, auto), align: (left + bottom, right + bottom),
  text(size: 8.2pt, tracking: 0.08em, fill: mute, upper[Build spec · Product · v1 for the first release]),
  text(size: 8.4pt, fill: mute)[Author Name · Date])
#v(10pt)
#columns(2, gutter: 10mm)[
  #label[Decided]
  - *Decision, in bold,* then why or what it implies.
  #label[Who owns what]
  - *Name:* their area.
  #label[Find out this week]
  + *Open question as a question?* What happens if the answer is late.
  #colbreak()
  #label[Left open for later]
  Options the client still chooses between, each with its cost and link.
  #label[Timeline]
  *Date range* What ships in it. \
  #label[It passes if]
  - Measurable criterion with the *number in bold.*
  #label[Guardrails]
  The rules that prevent the worst failures, in plain sentences.
]

#include "spec.typ"
