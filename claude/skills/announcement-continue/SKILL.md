---
name: announcement-continue
description: The Continue look, replicated from continue.dev. A quiet editorial page split in two, a left column of plain text (tiny letterspaced eyebrow, tight bold headline, airy body copy, hairline FAQ accordion) and a right half filled by one full-bleed art image (ink and watercolor architectural sketch by default) that fades into white. Use when the user asks for the "continue" look, theme or layout, a farewell, announcement, acquisition, thank-you, manifesto, waitlist or about page, or any calm editorial landing page with a single big artwork.
---

# Announcement Continue

One column of words, one wall of art. The page whispers; the image does the shouting.

## Before building: ask for the image

The right half carries the whole mood, so never ship it with a placeholder. Before writing the page, ask the user for the image, in one message:

> This look lives or dies on the right-hand artwork. Can you send a 4K (3840px wide or larger), high definition, portrait or square image? Pinterest-style art works best: an ink and watercolor architectural sketch, botanical line drawing, or loose editorial illustration on a white ground, so it melts into the page. If you'd rather not hunt, search Pinterest for "ink watercolor architectural sketch white background" or tell me to generate one from this prompt:
> "Loose pen and ink architectural sketch of crossing timber beams and scaffolding, overgrown with indigo and violet watercolor blooms, splatter and wash, white paper background, editorial illustration, 4K, high detail"

Rules for the image:
- At least 3840px on the long edge. If it is smaller, say so and ask for a bigger one; a soft image breaks the look.
- White or near-white ground on its left edge, so the fade into the page is invisible.
- One accent family (indigo and violet by default). The accent colour of the page comes from the image, nowhere else.
- Save it next to the page as `art.jpg` (or `.webp`), and compress it to stay under about 600 KB with `cwebp -q 82` or similar.

## The layout

Copy `assets/template.html` and fill it in. It is the exact replica: keep its numbers.

- Grid: two columns. Text column max 600px, left padding about 7vw, top padding 40px. Art fills the right 50vw, full height, `object-fit: cover`, anchored top right.
- Fade: the art has a left-edge mask, `linear-gradient(to right, transparent, #000 22%)`, so it bleeds into white.
- Header row: logo (outline mark 22px plus wordmark 21px, weight 400) on the left; nav links (Blog, Docs, GitHub) in grey #666, 14px, gap 24px, aligned to the right edge of the text column.
- Eyebrow: 11px, uppercase, letter-spacing 0.22em, #333, 72px below the header.
- Headline: IBM Plex Sans Condensed 700, clamp(26px, 2.2vw, 34px), letter-spacing -0.02em, line-height 1.1, pure black, 28px below.
- Body: IBM Plex Sans 400, 15px, line-height 1.7, #222, 20px between paragraphs, max 60ch. Inline links underlined with a 1px thin offset line, same colour as text.
- FAQ: an eyebrow like above, then rows separated by 1px #e5e5e5 hairlines, 16px vertical padding, 48px above the section, question 15px weight 500, 13px chevron, chevron on the right that rotates 180deg on open. Use `<details>`.
- Colours: white #fff ground, ink #000 to #222 text, #666 secondary, #e5e5e5 rules. No other colour on the page.
- Mobile (under 900px): art moves on top as a 56vh banner with a bottom fade into white, text below with 20px side padding.

## Don'ts

No buttons, no cards, no shadows, no gradients other than the art fade, no second accent, no icons beyond the logo and chevrons. Motion is limited to a 400ms fade-in of the art and the chevron turn.
