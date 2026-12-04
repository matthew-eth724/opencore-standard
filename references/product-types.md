# Product types

The single decision that sets the hero's artifact and the entry action. Get this wrong and no amount of type or colour fixes the page.

## How to infer the type from a repo

| Signal | Type |
|---|---|
| `package.json` has `bin` | CLI |
| `package.json` has `main`/`exports`/`module`, no `bin` | Library |
| `package.json` has `create-*` or a scaffold command | Framework |
| A server entry (`server.ts`, `app.ts`, a Dockerfile exposing a port) + API docs | Hosted API |
| `tauri.conf.json`, `electron-builder.yml`, an `.app`/`.exe` build target | Desktop app |
| `compose.yml` / `docker-compose.yml`, a `helm/` chart | Self-hosted service |
| A tool manifest (`mcp.json`, tool schemas), an agent harness | Agent tool |
| No install path at all; data + methodology | Benchmark |

If two apply, the **adoption step the user actually performs first** wins. A self-hostable API is still a Hosted API if most people use the hosted endpoint; it is Self-hosted if the README leads with `docker run`.

---

## Library / SDK

**Artifact:** typed code window. Filename in the bar, 8–20 lines, one import and one call.
**Entry action:** `bun add @scope/pkg` (show the runner tabs if you support several), copyable.
**Proof slot — swap:** show the adapter changing and the rest of the code not changing.

```
vercel()  →  railway()
```

Back it with a mechanism: a conformance suite, a shared result type, declared capabilities. "Vendor-neutral" asserted without a mechanism is noise.

**Above the fold:** H1, sub, install button, ~12-line code sample.
**Never:** a fake "trusted by" row, a dashboard screenshot of a product you don't ship.

---

## CLI

**Artifact:** a terminal transcript. Every line of output must be real and captured from a real run.
**Entry action:** `npx <pkg>`, `brew install`, or a one-line install script.
**Proof slot — safety:** dry-run, undo, confirmation requirements. CLIs face a "what if it eats my files" objection; answer it concretely.

```
--dry-run     prints every change, touches nothing
undo <id>     available for 7 days
--yes         destructive steps refuse to run without it
```

**Above the fold:** H1, sub, 3–6 lines of transcript including one success line and one muted status line.
**Never:** invented output. If the tool prints ASCII art on success, show the real art.

---

## Framework

**Artifact:** file tree plus one meaningful file, because the shape of the project is the product.
**Entry action:** the scaffold command.
**Proof slot — eject:** the `eject` command and the resulting plain file tree. Frameworks face lock-in fear; show the exit.

**Above the fold:** H1, sub, scaffold command, tree.
**Note:** if the framework is opinionated enough to have a philosophy, the manifesto section (§4 of SKILL.md) carries it and should be longer than usual — up to 24 words.

---

## Hosted API

**Artifact:** request → response, side by side.
**Entry action:** `curl` plus a key line. Pricing hint belongs near it.
**Proof slot — protocol:** name the standard you implement (OpenAPI, S3, OpenAI-compatible, OpenTelemetry), show the drop-in line, and link the self-host path if one exists.

**Above the fold:** H1, sub, request/response pair, free-tier or price line.
**Never:** hide the price. For APIs, "contact sales" reads as "expensive" and costs you the click.

---

## Desktop / local app

**Artifact:** your real UI, in a plain 1px frame. A genuine screenshot is the most honest artifact available here — the ban is on stock photos and mockups, not on your shipped product.
**Entry action:** Download, with the visitor's OS detected and the other platforms listed beneath.
**Proof slot — local:** four concrete claims, each with a mechanism.

```
no upload       the model runs on your device
no account      the app opens straight to your files
works offline   nothing calls home
export anytime  plain files on disk, documented directory
```

**Above the fold:** H1, sub, Download button, one screenshot.
**Never:** a screenshot of a feature that isn't in the build. Never a fake browser chrome around a native app.

---

## Self-hosted service

**Artifact:** `docker run` one-liner or a compose snippet.
**Entry action:** one command.
**Proof slot — your infra:** runs air-gapped, data never leaves the network, no phone-home, backup/restore documented.

**Above the fold:** H1, sub, the command, a "requires: Postgres 15" style line.
**Never:** bury the resource requirements. Finding out you need 8GB of RAM after deploying is the #1 self-hosting complaint.

---

## Agent tool / MCP

**Artifact:** the tool schema, or a copyable prompt. This audience pastes, not reads.
**Entry action:** **Copy quick start prompt** — a copyable LLM prompt, not just an install command.
**Proof slot — determinism:** fixed seed, fixtures, fake clock, recorded traces, offline mode.

```
recorded traces   replay a session without network
offline mode      the mock backend is the default in tests
fixed clock       time is injected, never read from the system
```

**Above the fold:** H1, sub, copy-prompt button, schema.
**Note:** tool descriptions are part of the API surface. If the schema is ugly, the page is ugly — show a real one.

---

## Benchmark / evidence

This is a proof artifact, not a product page. It has **no entry action**.

**Artifact:** stat cards over a sortable table.
**Hero:** thesis H1 (`<Category>, measured.`), a provenance line (who, when, how funded), 4–5 stat cards, a method link.
**Sections:** thesis · stat cards · scores table · best-for cards · per-metric charts · method · notes.

Requirements specific to this type:

- **Provenance line.** *"By <name> · open-source <tool> · independent, funded by private provider runs, zero pay-to-play."*
- **Stated rule.** Every score publishes its formula inline. *"Twice as slow as the best scores 50. Not measured means no result yet, not a 0."*
- **Weakest rank.** Every "best for" card names the pick's *worst* other ranking. This is what separates a benchmark from an ad.
- **Superscript notes.** Any caveat ("ran 4 vCPU, 16 GiB, not 4 vCPU, 8 GiB") gets a marker and a note under the block.
- **Machine-readable export.** Link a `use-cases.json` or similar so the data can be checked without scraping.
- **A provider pitch page.** Agencies and vendors will ask "can I be included?" Answer in public, with the rules.

**Never:** a CTA. Never a "Get started" button on a page that has nothing to start. Never a single aggregate score — it hides exactly the tradeoffs the page exists to expose.
