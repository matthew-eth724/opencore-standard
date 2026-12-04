# Checklist

Two passes. The script catches what is mechanical; this page catches what is not. Run both.

```bash
bash scripts/audit-page.sh path/to/index.html     # mechanical → zero FAIL required
```

---

## A. Judgement calls (the script cannot see these)

### Hero
- [ ] Holds ≤ 5 elements (eyebrow, H1, sub, actions, artifact).
- [ ] The artifact matches the product type — a CLI has a transcript, not a code window; a GUI has a screenshot, not a `curl`.
- [ ] One idea per line in the H1; the manual line breaks survive at 360px.
- [ ] The sub-headline's number is verifiable and current.
- [ ] If there is a version pill, it links to the changelog, and there is only one badge.

### Density
- [ ] Every bento card contains real output from the tool (a state row, a diff, a bar, a tree).
- [ ] No card is icon + title + paragraph.
- [ ] No card is nested inside another card.
- [ ] The page has at least one section that is *deliberately empty* — whitespace doing the work.

### Integrity
- [ ] The limits section would satisfy a skeptic in ten seconds.
- [ ] Every caveated number has a visible footnote, not a tooltip.
- [ ] Provenance is stated where it matters: who made it, when, how funded.
- [ ] Any scoring or ordering publishes its rule inline.
- [ ] License, price, and data location are stated.
- [ ] Code/terminal samples are CI-generated or captured; that fact is printed.

### Colour discipline
- [ ] The accent appears on ≤ 4 kinds of element across the whole page.
- [ ] Count the accent pixels at arm's length: if it reads as a *colour scheme*, it is over 3%.
- [ ] States have words or glyphs, never colour alone.
- [ ] No shadow anywhere on a dark ground.

### Copy
- [ ] Read every heading aloud. If it would fit any competitor's site, rewrite it.
- [ ] Zero occurrences of the banned vocabulary (`references/copy.md`).
- [ ] The close restates the H1's idea in different words and adds no new claim.

---

## B. Structural

- [ ] Nine sections present in order, or a documented omission.
- [ ] Exactly one `<h1>`; no heading level skipped.
- [ ] `<nav>` for nav and footer link groups; `aria-label` on each.
- [ ] Landmarks: `header`, `main`, `footer` used once each.
- [ ] The limits section is a real `<table>` with `<th scope="col">`, or an equivalent list with a caption.
- [ ] Family/footer links present and each is two lines (name + description).

---

## C. Responsive

Check 360 / 768 / 1024 / 1280 / 1440. At every width:

- [ ] No horizontal scroll (`document.documentElement.scrollWidth <= innerWidth`).
- [ ] Code/terminal panes scroll horizontally *inside* their container, not the page.
- [ ] The request/response panes stack below 760px.
- [ ] The bento collapses to one column below 900px.
- [ ] Lifecycle steps go single-column below 760px.
- [ ] Nav links collapse rather than wrap.
- [ ] The H1 has no orphaned word on its own line at 360px.

---

## D. Accessibility

- [ ] Skip link present and visible on focus.
- [ ] Focus ring visible on every interactive element (2px accent, 2px offset).
- [ ] Contrast: 4.5:1 body, 3:1 large text and UI borders.
- [ ] Copy buttons announce success in an `aria-live` region.
- [ ] Marquees pause on hover **and** focus-within.
- [ ] `prefers-reduced-motion: reduce` removes all transforms and loops.
- [ ] Every image has meaningful `alt`, or `alt=""` when decorative.
- [ ] Decorative SVGs are `aria-hidden="true"`.
- [ ] Interactive targets ≥ 24×24px (44×44 preferred on touch).

---

## E. Performance

- [ ] ≤ 2 self-hosted woff2 families (3 only when the display face is the brand), subset, `font-display: swap`.
- [ ] Hero artifact ≤ 200KB; explicit `width`/`height`; LCP element gets `fetchpriority="high"`.
- [ ] Diagrams are CSS/SVG, not images.
- [ ] No video above the fold.
- [ ] LCP element is text wherever possible.
- [ ] No layout shift from web fonts: `size-adjust` or a matched fallback.

---

## F. Ship gate

- [ ] `scripts/audit-page.sh` → zero FAIL.
- [ ] Everything in section A is either satisfied or has a one-line justification in the PR.
- [ ] A person who has never seen the tool can say what it does after five seconds on the hero.
- [ ] A person who has seen it can find the install/download/key action without scrolling.
