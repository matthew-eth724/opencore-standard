---
name: opencore-standard
description: The OpenCore Standard for developer-tool landing pages — build, rewrite, or audit a marketing page for a tool a developer adopts instead of building (package, CLI, framework, hosted API, desktop app, self-hosted service, agent tool, or benchmark). Supplies the product-type decision, four visual dialects with exact tokens, a nine-section blueprint, copy formulas, component markup, and a compliance checklist. Use when creating a new tool landing page, redesigning an existing one, or reviewing one for house-style violations.
---

# The OpenCore Standard

A house style for landing pages whose product is **a tool a developer adopts instead of building**.

The premise: the product is usually thin, the buyer is a skeptic, and the page has to win on **positioning discipline and visual confidence** rather than feature volume. Every rule below exists because a specific page proved it.

**The two-line summary:** name the job the tool removes, show the real interface, and be explicit about what it does not do.

```bash
npx skills add matthew-eth724/opencore-standard
```

---

## Activate this skill when

- Building a new landing page for a tool, CLI, library, API, app, or service.
- Redesigning an existing tool site or porting one page to a new visual language.
- Reviewing a landing page for style, copy, or component violations.
- Not for: docs pages, pricing tables, in-app UI, blog posts. They share the tokens, not the blueprint.

---

## Procedure

### 1. Fix the product type

Everything downstream hangs off this. Ask which row applies, or infer from the repo (a `package.json` `bin` → CLI; `main`/`exports` only → library; a server entry → hosted API; a Tauri/Electron config → desktop app; a `compose.yml` → self-hosted; no install path at all → benchmark).

| Type | Hero artifact | Entry action | Proof slot |
|---|---|---|---|
| **Library / SDK** | typed code window | `bun add <pkg>` | adapter swap |
| **CLI** | terminal transcript, real output | `npx <pkg>` / install script | safety: dry-run, undo |
| **Framework** | file tree + one meaningful file | scaffold command | eject path |
| **Hosted API** | request → response pair | `curl` + key line | protocol / self-host |
| **Desktop app** | real product UI | Download (detect OS) | local-first: no upload, no account, offline, export |
| **Self-hosted service** | `docker run` / compose | one command | runs air-gapped, your infra |
| **Agent tool / MCP** | tool schema | "Copy quick start prompt" | determinism, offline |
| **Benchmark** | stat cards + sortable table | *(none — no CTA)* | stated rule + notes |

**If you cannot name the type, you are not ready to design the hero.** Do not default to "code window + install command" — a desktop app with a fake install command is a lie, and a benchmark with a CTA is a broken page.

Full detail, including what must sit above the fold per type: `references/product-types.md`.

### 2. Pick one dialect

Choose by role, not taste. One dialect per page; never mix. Adjacent tools from the same publisher may share a dialect but must not share a hero — the artifact differs even when the tokens don't.

| Dialect | Use when | Ground |
|---|---|---|
| **Editorial Warm** | Broadest or flagship tool, "we handle the whole job" | warm near-black `#090908` |
| **Paper** | Should feel made-by-a-person: opinionated, local-first, playful | white letterpress |
| **Instrument** | Infrastructure, protocols, runtimes, agent tools | ink `#0b0b0c`, panels |
| **Data** | The page *is* the evidence | dark, dense |

Copy `assets/tokens.css`, set `data-dialect` on `<html>`, done. Full specs, signature devices, and type stacks: `references/dialects.md`.

### 3. Build the nine sections

Fixed order. Only slot 6 swaps, and it swaps by product type.

```
1 Nav            64px, sticky, blurred · logo · links · source · ONE filled CTA
2 Hero           H1 + literal sub + entry action + primary artifact
3 Works-with     marquee (8+) or chip row (≤8) — integrations, shells, formats, OSes
4 Manifesto      one line, 10–18 words, word-revealed
5 Value          bento: one wide artifact card + 2–4 cards, each with a real micro-visual
6 Proof          the objection-killer for your type (see §1)
7 Lifecycle      3–4 numbered steps, real vocabulary, each with a preview
8 Limits         table: trigger → behaviour → why. NEVER SKIP THIS.
9 Close          kicker (hero in 3 clauses) + value line + [start] [source]
  Footer         family tools (name + description, two lines), resources, legal
```

Optional, only when true: setup-choice (who holds keys / who pays), pricing anchor, sponsors, waitlist strip, version pill.

Component markup for all eleven components: `references/components.md`.

### 4. Write the copy from the formulas

Shapes are fixed; nouns and verbs are yours.

- **H1** ≤ 14 words, one of eight shapes: `Outcome, handled.` · `One <interface> for every <plural>.` · `Give your <actor> a <thing>.` · `<Category> for <audience>.` · `<Constraint you keep>, <consequence>.`
- **Sub-headline** literal, contains a number, one sentence of scope + one of breadth.
- **Section headings** two clauses — a claim and a refusal: *"Everything for the lifecycle. Nothing pretending to be magic."*
- **Micro-labels** lowercase, 2–4 words, a refusal: *no upload · no account · not a 0*.
- **CTAs** verb + object. Never "Learn more".

Formulas, voice rules, and the ban list: `references/copy.md`.

### 5. Prove it with the audit

Run the bundled script against the built page or the source file:

```bash
bash scripts/audit-page.sh path/to/index.html
```

It checks structure (required sections, one H1, limits present), copy hygiene (banned words, superlatives), and markup affordances (copy button, alt text, reduced-motion, focus states, font-display). Fix every FAIL before shipping; justify every WARN.

Then walk the manual checklist in `references/checklist.md` — the items a script cannot judge (does the hero hold ≤5 elements, does every bento card have a real micro-visual, is the accent under 3% of pixels).

---

## Non-negotiables

These do not vary by type or dialect.

1. The fastest path to value is above the fold — command, download, or key.
2. The sub-headline contains a number.
3. Section headings are claim + refusal sentences.
4. There is a limits section. Not optional.
5. Real interface as hero art. No stock photos, no mockups of unshipped features.
6. One accent colour, under ~3% of pixels.
7. No pure `#000` or `#fff` ground.
8. CTAs are verb + object.
9. No superlatives, exclamation marks, or "seamless / powerful / blazing".
10. Numbers needing caveats get visible footnotes, never tooltips.
11. Close restates the thesis, then offers start + source.
12. License, price, and data location are stated.
13. Samples are CI-generated or captured; print that they are.

---

## Bundled resources

| File | Read it when |
|---|---|
| `references/product-types.md` | Deciding the hero artifact and entry action |
| `references/dialects.md` | Choosing or implementing a visual language |
| `references/components.md` | Writing the markup for any of the eleven components |
| `references/copy.md` | Writing headlines, headings, labels, CTAs |
| `references/checklist.md` | Final pass, and judging anything the script can't |
| `assets/tokens.css` | Drop-in: four complete dialect token sets + utilities |
| `assets/page-starter.html` | Copy-paste skeleton with all nine sections wired |
| `scripts/audit-page.sh` | Before shipping, and on any review request |

---

## Validation checklist

- [ ] The product type is named, and the hero artifact matches it.
- [ ] Exactly one dialect is in use; tokens come from `assets/tokens.css`.
- [ ] All nine sections present in order (or a documented omission from §5).
- [ ] The limits section would satisfy a skeptic in ten seconds.
- [ ] `bash scripts/audit-page.sh <page>` reports zero FAIL.
- [ ] Manual checklist in `references/checklist.md` walked to the end.
- [ ] Every claim on the page carries a number, a name, or a mechanism.

---

## Common failure modes

| Symptom | Diagnosis | Fix |
|---|---|---|
| Page reads as generic SaaS | Display face is a neutral grotesk, or three-column icon+paragraph grid | Swap display to serif or pixel mono; replace the grid with real micro-visuals |
| Hero feels empty | Wrong artifact — usually a code window on a GUI product | Re-derive from §1 |
| Copy feels like it's selling | Superlatives, no numbers, "seamless" | Run `references/copy.md` formulas verbatim |
| No one trusts the claims | Limits section missing or buried at the bottom | Move it before the close; four rows minimum |
| Looks like every other tool page | Accent used on everything, or ground is `#000` | Cut accent to four element kinds; tint the ground |
| Mobile breaks at 360px | Fixed widths in the artifact or the bento | Use the `clamp()`s in `assets/tokens.css`; test 360/768/1024/1280/1440 |
