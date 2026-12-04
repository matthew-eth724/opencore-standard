# Components

Minimum viable markup for all eleven. Copy the block, tune tokens — never restyle from scratch, or the page drifts off-standard. Assumes `assets/tokens.css` is loaded and `data-dialect` is set on `<html>`.

---

## 1. Nav

```html
<header class="nav">
  <a class="nav__brand" href="/"><svg class="nav__mark" aria-hidden="true"><!-- 20–36px --></svg>Toolname</a>
  <nav class="nav__links" aria-label="Sections">
    <a href="/docs">Docs</a><a href="/guides">Guides</a><a href="/changelog">Changelog</a>
  </nav>
  <div class="nav__actions">
    <a href="https://github.com/…">GitHub</a>
    <a class="btn btn--primary" href="/docs">Get started <span aria-hidden="true">↗</span></a>
  </div>
</header>
```

```css
.nav{position:sticky;top:0;z-index:40;display:flex;align-items:center;gap:var(--s5);
  height:64px;padding:0 var(--gutter);background:color-mix(in srgb,var(--bg) 88%,transparent);
  backdrop-filter:blur(12px);border-bottom:1px solid var(--rule)}
.nav__brand{display:inline-flex;align-items:center;gap:.5rem;font-weight:600;font-size:1rem}
.nav__links{display:flex;gap:.25rem;margin-inline:auto}
.nav__links a{color:var(--text-muted);font-size:.875rem;padding:.375rem .75rem;border-radius:var(--r-full)}
.nav__links a:hover{color:var(--text);background:var(--surface)}
.nav__actions{display:flex;align-items:center;gap:var(--s4)}
@media (max-width:860px){.nav__links{display:none}}
```

One filled CTA maximum. GitHub is text, never a second button. Changelog / npm / Sponsor may appear above `sm`.

---

## 2. Hero

```html
<section class="hero">
  <p class="hero__eyebrow label">v1.0 — Introducing the new runtime →</p>   <!-- optional -->
  <h1 class="display-xl"><span>Custom domains,</span> <span>handled.</span></h1>
  <p class="lede hero__sub">Add, verify, monitor, and remove customer domains with one TypeScript API.</p>
  <div class="hero__actions">
    <a class="btn btn--primary" href="/docs">Install Toolname <span aria-hidden="true">↗</span></a>
    <button class="install" data-copy="bun add @scope/tool">
      <span class="install__sigil" aria-hidden="true">$</span>
      <code>bun add @scope/tool</code>
      <span class="install__icon" aria-hidden="true">⧉</span>
      <span class="sr-only" role="status" aria-live="polite"></span>
    </button>
  </div>
</section>
```

```css
.hero{display:flex;flex-direction:column;align-items:center;text-align:center;
  min-height:min(88vh,1000px);padding:clamp(140px,15vh,200px) var(--gutter) 0;isolation:isolate}
.hero__eyebrow{margin:0 0 var(--s5)}
.hero__sub{max-width:54ch;margin:var(--s5) auto 0}
.hero__actions{display:flex;flex-wrap:wrap;gap:var(--s3);justify-content:center;margin-top:var(--s7)}
.install{display:inline-flex;align-items:center;gap:var(--s3);padding:.55rem .6rem .55rem .9rem;
  font:inherit;color:inherit;background:var(--surface);border:1px solid var(--rule);
  border-radius:var(--r-md);cursor:pointer;transition:border-color var(--dur) var(--ease)}
.install code{font-family:var(--font-mono);font-size:.875rem}
.install__sigil{color:var(--text-faint)}
.install:hover{border-color:color-mix(in srgb,var(--text) 24%,var(--rule))}
```

**Copy behaviour** — icon swaps to a check for 1.5s, "Copied" is written into the live region, `execCommand` fallback when `navigator.clipboard` is unavailable. Never rely on the icon swap alone; screen readers need the announcement.

Non-command types swap `.install` for `Download for macOS` (detect OS, list the others beneath) or a key/get-started action. **Exactly one copyable artifact above the fold.**

---

## 3. Primary artifact

Four variants. Pick by product type (`references/product-types.md`).

### 3a. Code window

```html
<figure class="art">
  <figcaption class="art__bar"><span>domains.ts</span><button class="art__copy">Copy</button></figcaption>
  <pre tabindex="0" aria-label="TypeScript example"><code><span class="ln"><span class="tok-k">import</span> { <span class="tok-f">createDomainClient</span> } <span class="tok-k">from</span> <span class="tok-s">"@scope/domain-sdk"</span></span>
<span class="ln"> </span>
<span class="ln"><span class="tok-k">const</span> domains = <span class="tok-f">createDomainClient</span>({</span>
<span class="ln">  provider: <span class="tok-f">vercel</span>({ token: process.env.<span class="tok-p">VERCEL_TOKEN</span>! }),</span>
<span class="ln">})</span></code></pre>
</figure>
```

### 3b. Terminal transcript — for CLIs

Every line of output must be real.

```html
<figure class="art">
  <figcaption class="art__bar"><span>terminal</span><span class="art__meta">zsh</span></figcaption>
  <pre tabindex="0" aria-label="Terminal session"><code><span class="ln"><span class="tok-p">$</span> tool build --watch</span>
<span class="ln tok-ok">✓ 412 modules transformed</span>
<span class="ln tok-ok">✓ built in 340ms</span>
<span class="ln tok-dim">watching for changes…</span></code></pre>
</figure>
```

### 3c. Request → response — for hosted APIs

```html
<div class="rr">
  <pre class="rr__req"><code><span class="tok-p">POST</span> /v1/send
Authorization: Bearer $KEY
{ "to": "+14155550123", "body": "Shipped." }</code></pre>
  <pre class="rr__res"><code><span class="tok-ok">201</span>
{ "id": "msg_01JQ…", "state": "queued" }</code></pre>
</div>
```

```css
.rr{display:grid;grid-template-columns:1fr 1fr;border:1px solid var(--rule);
  border-radius:var(--r-md);overflow:hidden;background:var(--surface)}
.rr pre{margin:0;padding:var(--s5);font-family:var(--font-mono);font-size:.8125rem;line-height:1.7;overflow:auto}
.rr__res{border-left:1px solid var(--rule);background:var(--surface-2)}
@media (max-width:760px){.rr{grid-template-columns:1fr}
  .rr__res{border-left:0;border-top:1px solid var(--rule)}}
```

### 3d. Product frame — for a GUI

```html
<figure class="shot">
  <img src="/ui/editor.webp" width="1600" height="1000"
       alt="The editor with a project open"
       loading="eager" fetchpriority="high" decoding="async">
  <figcaption class="body-sm">A real session — no staging.</figcaption>
</figure>
```

```css
.shot{margin:0;border:1px solid var(--rule);border-radius:var(--r-md);overflow:hidden;background:var(--surface)}
.shot img{width:100%;height:auto}
.shot figcaption{padding:var(--s3) var(--s4);border-top:1px solid var(--rule)}
```

### Shared artifact styles

```css
.art{background:var(--surface);border:1px solid var(--rule);border-radius:var(--r-md);overflow:hidden}
.art__bar{display:flex;justify-content:space-between;align-items:center;
  padding:.5rem .875rem;border-bottom:1px solid var(--rule);
  font-family:var(--font-mono);font-size:.75rem;color:var(--text-faint)}
.art pre{margin:0;padding:var(--s5);overflow:auto;font-family:var(--font-mono);
  font-size:.875rem;line-height:1.7;font-variant-ligatures:none;tab-size:2}
.tok-k{color:var(--code-kw)} .tok-f{color:var(--code-fn)} .tok-s{color:var(--code-str)}
.tok-p{color:var(--code-prop)} .tok-ok{color:var(--ok)} .tok-warn{color:var(--warn)}
.tok-dim{color:var(--text-faint)}
```

**Rule for all four:** filename or context in the bar. Never fabricate output. If a result is shown, it was captured from a real run, and the provenance is printed — *"typechecked in CI"*, *"captured 2026-11-04"*, or a *Replay* control for an interactive simulation.

---

## 4. Works-with strip

**Marquee** for 8+, **chip row** for ≤8.

```html
<div class="marquee" role="list" aria-label="Works with">
  <ul class="marquee__track">
    <li class="marquee__item"><span class="logo" style="--logo:url(/logos/vercel.svg)" aria-hidden="true"></span>Vercel</li>
  </ul>
</div>
```

```css
.marquee{overflow:hidden;mask-image:linear-gradient(90deg,transparent,#000 8%,#000 92%,transparent)}
.marquee__track{display:flex;gap:var(--s8);width:max-content;animation:marquee 40s linear infinite}
.marquee:hover .marquee__track,.marquee:focus-within .marquee__track{animation-play-state:paused}
@keyframes marquee{to{transform:translateX(-50%)}}
@media (prefers-reduced-motion:reduce){
  .marquee__track{animation:none;flex-wrap:wrap;justify-content:center;width:auto}
}
```

Duplicate the list once for the seamless loop, and mark the duplicate `aria-hidden="true"` with `tabindex="-1"` on its links. Logos monochrome at 60–70% opacity, brightening on hover, **always with the name beside the mark**.

The slot adapts: integrations (SDK), supported shells (CLI), file formats (converter), providers (API), operating systems (app).

---

## 5. Manifesto

One sentence, 10–18 words, split into word spans for the reveal.

```html
<section class="manifesto">
  <p class="manifesto__copy">
    <span style="--i:0">Add </span><span style="--i:1">the </span><span style="--i:2">hostname. </span>
    <span style="--i:3">Return </span><span style="--i:4">the </span><span style="--i:5">exact </span>
    <span style="--i:6">DNS. </span><span style="--i:7">Track </span><span style="--i:8">it </span>
    <span style="--i:9">until </span><span style="--i:10">the </span><span style="--i:11">domain </span>
    <span style="--i:12">is </span><span style="--i:13">ready.</span>
  </p>
</section>
```

```css
.manifesto{padding:clamp(88px,12vw,168px) var(--gutter);text-align:center}
.manifesto__copy{font-family:var(--font-display);font-weight:var(--display-weight);
  font-size:clamp(1.75rem,3.4vw,3.25rem);line-height:1.15;letter-spacing:-.03em;
  max-width:22ch;margin:0 auto;text-wrap:balance}
.manifesto__copy span{opacity:0;transform:translateY(8px);
  transition:opacity .5s var(--ease),transform .5s var(--ease);
  transition-delay:calc(var(--i) * 40ms)}
.manifesto.is-visible span{opacity:1;transform:none}
@media (prefers-reduced-motion:reduce){
  .manifesto__copy span{opacity:1;transform:none;transition:none}
}
```

Reveal with a single `IntersectionObserver` at 15% threshold adding `.is-visible`.

---

## 6. Bento

```css
.bento{display:grid;grid-template-columns:repeat(12,1fr);gap:var(--s4)}
.bento>article{border:1px solid var(--rule);border-radius:var(--radius-card);padding:var(--s6);
  background:var(--surface);display:flex;flex-direction:column;gap:var(--s3)}
.bento>.span-7{grid-column:span 7}.bento>.span-5{grid-column:span 5}
.bento>.span-6{grid-column:span 6}.bento>.span-4{grid-column:span 4}
@media (max-width:900px){.bento>*{grid-column:span 12}}
```

**Composition rule:** every card holds a micro-visual that is real output from the tool — a state row, a diff, a timing bar, a swap arrow, a file tree, a keybinding. A card with only an icon, a title and a paragraph is a violation. That is the generic SaaS grid this standard exists to replace.

---

## 7. Proof slot

One per page, chosen by product type. Same shape every time: **claim, mechanism, and something runnable or inspectable.**

### Swap (library)

```html
<div class="swap">
  <code class="swap__a">vercel<span class="tok-p">()</span></code>
  <svg class="swap__arrow" aria-hidden="true"><!-- 18px arrow --></svg>
  <code class="swap__b">railway<span class="tok-p">()</span></code>
</div>
```
Mechanism line: *"Every adapter passes the same conformance suite. Moving providers is an import change, not a rewrite."*

### Safety (CLI)

```html
<dl class="ledger">
  <div><dt>Dry run</dt><dd><code>--dry-run</code> prints every change, touches nothing</dd></div>
  <div><dt>Undo</dt><dd><code>tool restore &lt;id&gt;</code> for 7 days</dd></div>
  <div><dt>Confirm</dt><dd>destructive steps require <code>--yes</code></dd></div>
</dl>
```

### Eject (framework)

Show the `eject` command and the resulting plain file tree. Lock-in fear is answered with a file listing, not an adjective.

### Protocol (hosted API)

Name the standard (OpenAPI, S3, OpenAI-compatible, OpenTelemetry), show the one-line drop-in replacement, link the self-host path.

### Local (desktop / self-hosted)

Four concrete claims with mechanisms:

```html
<ul class="pledges">
  <li><b>No upload</b><span>The model runs on your device.</span></li>
  <li><b>No account</b><span>The app opens straight to your files.</span></li>
  <li><b>Works offline</b><span>Nothing calls home.</span></li>
  <li><b>Export anytime</b><span>Plain files on disk, documented.</span></li>
</ul>
```

### Determinism (agent tool)

Fixed seed, fixtures, fake clock, recorded traces, offline default in tests. Show the fixture, not the promise.

### Method (benchmark)

Who funded it, what was measured, what was excluded, the exact scoring rule, and the raw export link.

---

## 8. Lifecycle steps

```html
<ol class="steps">
  <li class="step">
    <span class="step__n label">01 — Add</span>
    <div class="step__preview" aria-hidden="true"><!-- real micro-UI --></div>
    <h3 class="h3">Attach a hostname</h3>
    <p class="body-sm">Validate once, add it to the configured resource, and safely handle repeat requests.</p>
  </li>
</ol>
```

```css
.steps{display:grid;gap:0;margin:0;padding:0;list-style:none}
.step{display:grid;grid-template-columns:8rem 1fr;gap:var(--s6);
  padding:var(--s6) 0;border-top:1px solid var(--rule);align-items:start}
.step__n{color:var(--text-faint)}
.step__preview{min-height:72px;display:flex;align-items:center;justify-content:center;
  background:var(--surface);border-radius:var(--r-sm);margin-bottom:var(--s3)}
@media (max-width:760px){.step{grid-template-columns:1fr}}
```

Use the tool's real vocabulary: *Add → Configure → Activate → Remove*, *Install → Run → Verify → Ship*. Never marketing verbs.

---

## 9. Limits table

The integrity section. Four rows is the sweet spot.

```html
<table class="limits">
  <caption class="sr-only">What happens when a provider rejects a message</caption>
  <thead><tr><th scope="col">When</th><th scope="col">What happens</th><th scope="col">Why</th></tr></thead>
  <tbody>
    <tr><td><b>Accepted</b></td><td>Resolves</td><td>Nothing else is tried.</td></tr>
    <tr><td><b>Blocked sender, auth, or rate limit</b></td><td>Falls back</td><td>The next provider is tried; a rate limit is retried on the same one first.</td></tr>
    <tr><td><b>Bad input or opted out</b></td><td>Throws</td><td>Another provider would reject it too.</td></tr>
    <tr><td><b>Timeout or unknown outcome</b></td><td>Throws</td><td>It may already be in flight, so it is never retried.</td></tr>
  </tbody>
</table>
```

```css
.limits{width:100%;border-collapse:collapse;font-size:.9375rem}
.limits th{text-align:left;font-family:var(--font-mono);font-size:.6875rem;letter-spacing:.14em;
  text-transform:uppercase;color:var(--text-faint);padding:0 var(--s4) var(--s3) 0;
  border-bottom:1px solid var(--rule)}
.limits td{padding:var(--s4) var(--s4) var(--s4) 0;border-bottom:1px solid var(--rule-soft);vertical-align:top}
.limits td:first-child{width:26%;color:var(--text)}
.limits td:nth-child(2){width:16%;color:var(--text-muted)}
```

Equivalent forms that satisfy the same rule: a status ledger, a numbered caveat list, a per-platform support matrix. What matters is that a skeptic finds an explicit *"this is what we do not promise"* and can scan it in ten seconds.

---

## 10. Close

```html
<section class="close">
  <p class="close__kicker">Add the hostname. Show the records. Wait for ready.</p>
  <h2 class="display-l">Ship custom domains without rebuilding the workflow.</h2>
  <div class="close__actions">
    <a class="btn btn--primary" href="/docs">Start building</a>
    <a class="btn btn--ghost" href="https://github.com/…">View source</a>
  </div>
</section>
```

```css
.close{padding-block:var(--section-y);text-align:center}
.close__kicker{font-family:var(--font-mono);font-size:.8125rem;letter-spacing:.04em;
  color:var(--text-faint);margin:0 0 var(--s5)}
.close__actions{display:flex;gap:var(--s3);justify-content:center;margin-top:var(--s7);flex-wrap:wrap}
```

Kicker = hero compressed to three clauses. H2 = the value in one line. Buttons = *start* then *source*, in that order.

---

## 11. Footer

```html
<footer class="footer">
  <div class="footer__brand">… mark + name …</div>
  <nav class="footer__col" aria-label="More tools">
    <span class="label">More from Publisher</span>
    <ul>
      <li><a href="https://social-sdk.dev"><b>Social SDK</b> <span>TypeScript SDK for social APIs</span></a></li>
      <li><a href="https://email-sdk.dev"><b>Email SDK</b> <span>Email for TypeScript apps</span></a></li>
    </ul>
  </nav>
  <nav class="footer__col" aria-label="Resources">Docs · Blog · Sitemap · Contributing · Sponsor</nav>
</footer>
```

```css
.footer{display:grid;grid-template-columns:1fr 1fr 1fr;gap:var(--s8);
  padding:var(--s8) var(--gutter);border-top:1px solid var(--rule)}
.footer__col ul{list-style:none;margin:var(--s4) 0 0;padding:0;display:grid;gap:var(--s3)}
.footer__col a{display:grid;gap:.15rem;font-size:.9375rem}
.footer__col a b{font-weight:560}
.footer__col a span{color:var(--text-muted);font-size:.875rem}
@media (max-width:760px){.footer{grid-template-columns:1fr;gap:var(--s6)}}
```

Family entries are **two lines**: bold name plus muted description. This is how a portfolio compounds — every page advertises the others.
