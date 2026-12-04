# opencore-standard

An Agent Skill for building landing pages for developer tools: a house style extracted from how OpenCore ships product pages, and generalised past TypeScript SDKs to any tool a developer adopts instead of building.

The premise: the product is usually thin, the buyer is a skeptic, and the page has to win on **positioning discipline and visual confidence** rather than feature volume.

> Name the job the tool removes, show the real interface, and be explicit about what it does not do.

## What's in it

| Path | What it is |
|---|---|
| `SKILL.md` | Activation layer — product-type decision, dialect table, nine-section blueprint, thirteen non-negotiables |
| `references/product-types.md` | How to infer the type from a repo, and what each type requires in the hero and proof slot |
| `references/dialects.md` | Four visual languages: Editorial Warm, Paper, Instrument, Data — tokens and signature devices |
| `references/components.md` | Eleven components with paste-ready HTML + CSS |
| `references/copy.md` | Eight H1 shapes, heading grammar, banned vocabulary, worked rewrite |
| `references/checklist.md` | The judgement calls a script cannot make |
| `assets/tokens.css` | Drop-in, four dialect token sets keyed on `data-dialect` |
| `assets/page-starter.html` | All nine sections wired, with working copy-button and reduced-motion JS |
| `scripts/audit-page.sh` | Mechanical compliance check; exits 1 on any failure |

## Install

```bash
npx skills add matthew-eth724/opencore-standard
```

Detects your installed agents and links the skill into each one. Add `-g` for a global install, or `-a claude-code` to target a single agent.

To install by hand instead, copy the folder into your skills directory:

```bash
cp -r opencore-standard ~/.claude/skills/     # or ~/.agents/skills/
```

The skill activates on its `description` — building, rewriting, or reviewing a tool landing page.

## Use

Ask for a page and the agent loads `SKILL.md`, picks a dialect, and fills the blueprint. To check existing work:

```bash
bash scripts/audit-page.sh path/to/index.html
```

Output is PASS / WARN / FAIL per rule. Zero FAIL is the ship gate; WARN items are judgement calls covered in `references/checklist.md`.

It catches what is mechanical — banned superlatives, hedged claims, a missing limits section, missing `alt`, pure `#000`/`#fff` grounds, missing viewport, more than one `<h1>` — and defers what is not.

## The two ideas worth stealing

**Product type decides the hero.** A CLI gets a terminal transcript with real output; a desktop app gets a download button and a real screenshot; a benchmark gets provenance and no CTA at all. Defaulting everything to "code window + install command" is how tool pages end up wrong.

**Honesty is the differentiator.** Every page carries a limits section — what breaks, what is not promised, and why. It is the highest-value content on the page, and the reason the claims above it are believed.

## Provenance

Extracted by studying six published pages: domain-sdk.dev, social-sdk.dev, email-sdk.dev, sms-sdk.vercel.app, sandbox-sdk.app, and aisandboxbench.com.

This is an independent style analysis, not an official OpenCore publication. The patterns are documented because they are unusually disciplined, not with permission or endorsement.

## License

MIT
