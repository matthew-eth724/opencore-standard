# Dialects

Four visual languages. Pick by product role, never by taste. One per page.

Adjacency rules:
- A page that is the **proof artifact** for another product uses **Data** and links back to it.
- A paid hosted layer inside a free local tool keeps the local tool's dialect and adds one waitlist strip. It does not get its own visual language.
- Two tools from one publisher may share a dialect but must not share a hero — the artifact differs even when the tokens don't.

All four read from `assets/tokens.css`, keyed on `data-dialect`.

---

## 1. Editorial Warm — "the object is handled"

Use for the broadest or flagship tool: the one whose pitch is "we handle the whole job."

```
ground      #090908        surface   #11110f     surface-2  #171715
text        #f4f3ef        muted     #a09f97     faint      #6e6d66
rule        #2b2b27        accent    #7ba2ff
display     Iowan Old Style, Baskerville, Times New Roman, serif — 400
ui          Geist, ui-sans-serif            mono  Geist Mono
display     clamp(3.25rem, 8.1vw, 8.5rem) / .88 / -.066em
radius      2px            rule 1px         alignment  centred hero, left body
```

**Why it reads expensive:** a serif at 400 weight with leading below 0.9 and tracking near −0.07em. The type is doing all the work; there is no ornament. Cards are flat, borders are hairlines, there are no shadows anywhere on the page.

**Signature devices**
- **Word-by-word manifesto.** One sentence, split into `<span>`s, revealed on scroll with a 40ms stagger.
- **Status ledger card.** Renders your own state model as UI: `Routing / Configured`, `Ownership / Verified`, `TLS / Issued`. This is the single best card on any page in this family — it makes the product's honesty visible.
- **`TYPE · value · purpose` rows.** `TXT · _acme-challenge.app · certificate`.
- **Three-node architecture diagram.** Your app → the tool → the things it talks to, with arrow glyphs and two-line labels.
- **Lifecycle accordion.** Each step expands to a micro-preview of what that step looks like.

**Avoid:** drop shadows, rounded corners above 2px, more than one accent element per viewport.

---

## 2. Paper — "made by a person"

Use when the tool should feel authored: opinionated, local-first, a little playful.

```
ground      #ffffff        ink       #1c1a17     ink-soft   #57534c
wire        #8a857c        rule      #e7e2da     marker     #e8542f  (text-safe #c9441f)
dark mode   ground #131110, ink #f2efe9, ink-soft #beb7aa, wire #989184
display     Fraunces (variable serif) — 430
ui          same serif at 380 (the body is serif too)
annotation  a hand-lettered face (Caveat / Kalam / custom brush) — 19–24px, marker, rotated -1.6°
mono        ui-monospace
display     clamp(34px, 5vw, 58px) / 1.1 / -.02em, max 23ch, text-wrap: balance
radius      0–10px        rule 2px solid ink
```

**The whole trick:** every element gets 0.4–1.6° of static rotation. A strict grid with no rotation looks like a template; the same grid rotated by half a degree looks hand-set. Rotations never animate.

**Signature devices**
- **Scribble underline** under one key phrase — an inline SVG squiggle, not a border-bottom.
- **Brush-stroke CTA** — an SVG blob behind white text, rotated −0.8°. Hover changes the rotation, not the colour.
- **Ticket-stub chips** with dashed perforation, for platform or format lists.
- **Rotated install box** — 2px ink rectangle at 0.4°, with the package-manager tabs above it.
- **Torn-paper code window** — a ragged top edge instead of a title bar.
- **Hand-lettered annotations** naming things the layout can't: `direct adapters, no middleman:`.

**Avoid:** gradients, glass, blur, and any shadow. Ink on paper means flat.

**Dark mode** is a complete second token set, not a filter. Ship both or omit the toggle.

---

## 3. Instrument — "this is a machine, and it is honest"

Use for infrastructure, protocols, runtimes, and agent tools. The mechanical look is the point.

```
ground      #0b0b0c        panel     #111214     panel-2    #16171a
text        #ecebe8        body      #c7cdd6     muted      #8d8e93
faint       #697180        rule      #23252a     rule-soft  rgba(255,255,255,.09)
accent      #efa43b        ok        #8fc79a     warn       #d98a7a
display     Geist Pixel Square (or Geist Sans) — a pixel face suits terminal-flavoured tools
ui          Geist Sans                      mono  Geist Mono
frame       1280px   gutter  clamp(20px, 4vw, 72px)
display     centred H1, then every section left-aligned inside the frame
radius      10px          rule 1px hairline
```

**Why it reads credible:** the frame is visible. Hairline rules, registration marks, and mono labels say "instrument panel," which is exactly what the buyer wants infrastructure to be.

**Signature devices**
- **Version pill.** `Introducing <tool> 1.0 →` in the hero eyebrow, linking to the changelog. The only place a badge belongs.
- **Three-cell labelled strip.** `INSTALL / CREATE / RUN` — mono uppercase eyebrow, artifact box, muted caption. Replaces a whole value section when the product is one command.
- **Registration crosshairs** at grid intersections. 8–12px, faint.
- **Hatched diagonal strip** as a section divider, instead of whitespace alone.
- **Mono filenames** on every artifact: `send.ts`, `terminal`, `compose.yml`.

**Optional second mode:** a complete light token set behind a toggle. Ship both sets fully, or omit the toggle — a half-built light mode is worse than none.

---

## 4. Data — "here are the numbers"

Only for evidence pages: benchmarks, comparisons, methodology.

```
ground      dark, low-chroma          numerals  tabular (font-variant-numeric: tabular-nums)
rule        1px, 8–12% opacity        category hues: one per column, desaturated
type        UI face for prose, data face for every number, brand face for section headings only
radius      6px
```

**Signature devices**
- **Stat cards.** Big dotted number, label above, provenance below (`5 runs`). Five across on desktop.
- **Inline bar cells.** Each numeric cell holds the number plus a 2px micro-bar scaled to that column's max. This is what makes a dense table readable without a chart.
- **Stated scoring rule** printed under the table, not in a tooltip.
- **Best-for cards** naming the measure, the runner-up with a ratio, and the pick's **weakest rank**.
- **Superscript notes** under every data block, ordered, one caveat per line.
- **`use-cases.json`** linked for machine readers.

**Never:** a single aggregate score, a CTA, or a tooltip carrying a caveat.

---

## Cross-dialect rules

| Rule | Applies to all four |
|---|---|
| Accent appears on ≤4 kinds of element | yes |
| Ground is tinted, never `#000`/`#fff` | yes |
| Syntax colours are their own muted ramp, not the accent | yes |
| Three type roles: display, UI, mono | yes |
| Display face is never a neutral grotesk | yes |
| No shadows on dark grounds — use raised surfaces | yes |
| `prefers-reduced-motion` collapses all animation | yes |
| Rotations, if used, never animate | yes |
| Focus ring: 2px accent, 2px offset, `:focus-visible` only | yes |

## Syntax token ramp

Shared across dark dialects; the paper dialect uses its own warm ramp. These are deliberately *not* the accent colour — code that is tinted with the brand accent looks like a screenshot of a themed editor, not like code.

```
dark:   kw #d39e8a   fn #b7c7d6   str #cdbb8c   prop #a9b8a0   comment #5f6674
paper:  kw #9a4a2e   fn #2f5577   str #7a5f1a   prop #4d6440   comment #8a857c
```
