---
name: google-swe
description: The staff-engineer build spec PDF, the way a Google senior engineer ships a design doc and release plan. A cover page, a two-page brief (how it works in 100 words, what can still change, what each part does, decisions, owners, open questions, timeline, pass criteria, guardrails), then a full engineering spec (goals, product spec, architecture, integration contract, data model, state machine, API, security, observability, testing, release plan, release notes, risks). Google Sans, one sky accent, spacious and verified page by page. Use when the user asks for a build spec, engineering spec, design doc, release notes, product spec, release plan or "staff engineer" PDF for any product.
---

# google-swe

One PDF that a team can build from on Monday. Page 1 sells it, pages 2 and 3 tell anyone what does what, and the spec settles every engineering question before code.

## Before writing: decide everything

Never write the spec on guesses. Ask the user multiple-choice questions (AskUserQuestion, up to 4 per round, a recommended option first, written as if they made the call) until every row below has an answer: who uses it and where, what v1 ships and what it doesn't, the platform and stack, integrations and their limits, identity and data rules, payments, hardware, hosting and data region, monitoring, testing, owners, the release date and what "it worked" means. Research any external API or law the answers depend on, and cite it with links. Record the answers in `decisions.md`, one line each.

## Build

1. Copy `assets/template/build-spec.typ` and `assets/template/spec.typ` into the project. When `assets/example/` exists (private copy only), read it to see the density and tone each section needs.
2. Keep every style line at the top of both files exactly as it is. Replace only the content.
3. Build with folio (Typst; Python lives at `C:/Users/roshh/AppData/Local/Programs/Python/Python312/python.exe` when Git Bash has none):
   `python ~/.claude/skills/folio/scripts/folio.py build build-spec.typ --sheet sheet.png`
   Then `--png pages --ppi 80` to read single pages.

## The document

- **Cover.** Eyebrow `Company for Client · Build spec v1`, a title of six to eight words at 44pt ("The software behind the X at Y"), a one-sentence grey caption, author and date at the foot.
- **Brief page 1.** Title "The product: what does what". *How it works*: exactly about 100 words, end to end, in the order the user lives it, naming the system of record and what stays manual. *Open to change*: the decisions that can still move, each with its current choice. Then the parts table: Part (with where it runs as a grey second line), Does, Built from (libraries as short GitHub links via `#gh("owner/repo")`).
- **Brief page 2.** Two columns: Decided, Who owns what, Find out this week (numbered questions with a deadline), Left open for later, Timeline by week, It passes if (numbers in bold), Guardrails.
- **Spec.** Numbered sections, each a short intro then tables of `[*name*], [one or two sentences]` rows: Summary with goals and non-goals; Product spec with users, flows, the exception path, functional and non-functional requirements (latency, availability, privacy, accessibility); Architecture with components and trust boundaries; the integration contract (calls per step, rate budget, every error code and our response, rules enforced); Data model; State machine; Internal API; Security and privacy; Observability with alert thresholds; Testing and repository layout; Release plan with milestones, exit checks, a go or no-go checklist and rollback; Release notes (New, Known limitations, Requires); After the release; Risks with mitigations.

## Style (already in the template)

- Google Sans 10.5pt body, 12pt for the brief's opening paragraphs, Medium for bold and headings; JetBrains Mono 9.3pt for API names. Never below 10pt for body text; small type reads as amateur.
- Ink `#202124`, grey `#5f6368`, one accent sky `#0284c7` for links, list dashes, numbers, section labels and "Open to change". No other colour, no lines, boxes or fills.
- Section labels are small uppercase tracked text in sky; spec headings carry a "SECTION N" label above them.
- Leading 0.72em, 34pt above each spec section, 20pt above each brief label, 4.6pt row padding in spec tables.
- Tables and lists never split across pages (`breakable: false`), and headings stick to what follows.

## Writing

Lead with the decision. Plain words, concrete numbers, real names, dates as "20 January 2027". Bold the phrase a skimmer needs, never a whole sentence. No slop ("seamless", "leverage", "robust"), no emoji, few em dashes. Mark unconfirmed facts "(to confirm)" rather than hedging prose. The author is the user; no AI attribution anywhere.

## Verify every page

Render at 80 ppi and read every page, then 250 ppi on any spot that looks off. Fix before handing over:
- a table or list row stranded at the top of a page, a heading alone at the bottom;
- text colliding between table columns, a label wrapping in a narrow column, a path or link breaking mid-name (widen the column or use `box`);
- a page under a third full, except the last;
- any text below 10pt in the body.
Then open the PDF in Chrome (`cmd //c start chrome "<path>"`) and give the user the path, the page count and what is still open.
