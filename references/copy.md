# Copy formulas

Sentence shapes are fixed. Nouns and verbs are yours. The shapes exist because they survived a skeptical reader.

---

## The one rule everything else serves

> **Every claim carries a number, a name, or a mechanism.**

If a sentence has none of the three, it is decoration. Delete it or give it one.

```
BAD:   Powerful, flexible, and blazing fast.
GOOD:  412 modules in 340ms on an M2 Air.

BAD:   Works with many providers.
GOOD:  Works with 12 providers. Swap one import to change.

BAD:   Enterprise-grade security.
GOOD:  Runs in your VPC; no outbound calls after install.
```

---

## H1 — eight shapes

Pick one. ≤ 14 words. ≤ 2 lines at max size. One comma or one period, never both. No questions. No puns.

| Shape | Example | Use when |
|---|---|---|
| `<Outcome>, <past participle>.` | Custom domains, handled. | Whole value is a finished job |
| `One <interface> for every <plural>.` | One `send()` for every SMS provider. | Compression is the pitch |
| `<Verb> <object> in <unit>.` | Deploy a preview in one command. | Speed is the pitch |
| `<Verb> <object> with one <unit>.` | Post to eight platforms with one call. | Breadth is the pitch |
| `Give your <actor> a <thing>.` | Give your agent a sandbox. | The audience is named |
| `<Category> for <audience>.` | Email for TypeScript apps. | Positioning, not feature |
| `<Noun>, <adjective>.` | Cloud sandboxes, measured. | Evidence pages |
| `<Constraint you keep>, <consequence>.` | Your files stay on your machine. | Local-first / privacy is the pitch |

**The H1 names the job removed, not the mechanism.**
Correct: "Custom domains, handled."
Wrong: "A TypeScript SDK for the Vercel Domains API."

Break the line manually with a `<span>` per clause so the rhythm survives every breakpoint.

---

## Sub-headline

One sentence of scope, one of breadth. Literal. Contains a number.

```
<verb>, <verb>, <verb>, and <verb> <object> with one <unit>.
<count> <things>, <more things>, and <more things>.
```

> Add, verify, monitor, and remove customer domains with one TypeScript API.
> Add an isolated sandbox to your app with one import. Commands, files, and git across 21 cloud providers, Docker, agentOS, and Memory.
> A typed TypeScript client for Twilio, Telnyx, Plivo, Vonage, Bandwidth, and Sinch. It tells you which provider took each text, or why none did.

No adjectives. No "simple", "easy", "modern".

---

## Section headings

Two clauses. First = what it covers. Second = what it refuses.

```
Everything <scope> needs. One <unit>.
Everything for the <lifecycle>. Nothing pretending to be <magic>.
<Swap the adapter>. <Keep the code.>
If <failure>, <next step>.
<What you get back>.                     ← bare form, once per page
<The risk the reader is worried about>.  ← e.g. "Honest readiness", "Where the data goes"
```

Banned: "Features", "Why choose us", "How it works", "Benefits", "Built for developers".

The second clause is where the personality lives. It answers the objection the reader is already forming:

| First clause | Second clause does this |
|---|---|
| Everything needed for the lifecycle. | Nothing pretending to be magic. |
| Change the adapter. | Keep the workflow. |
| If one provider says no, | the next one gets a try. |
| Webhooks, opt-outs, and tests | are already built. |

---

## Micro-labels

Lowercase. 2–4 words. A refusal or a qualifier. Under a card, beside a state, after a claim.

```
no double posts · no made-up zeros · where platforms allow · runs offline
not a 0 · no middleman · the provider remains the source of truth
no upload · no account · your files, your disk
```

These are the highest-density trust signals on the page. They cost three words and pre-empt a week of support tickets.

---

## CTA verbs

`Install <Tool>` · `Read the docs` · `Start building` · `Download for <OS>` · `Try it in the browser` · `Copy install command` · `Copy quick start prompt` · `See the benchmark` · `View source` · `Star on GitHub`

Rules: verb + object. Never "Learn more", "Get started" alone, "Submit", or "Explore". The label predicts the destination.

`Copy quick start prompt` — a copyable LLM prompt rather than only a shell command — is the current-era affordance. Add it when the tool is agent-consumable.

---

## Voice

- Declarative. Subject, verb, object. No hedging, no "we believe", no "we're excited to announce" (that belongs in a changelog, not a landing page).
- Second person only in instructions: *"Use the machine you already have."*
- Lowercase register is allowed in exactly one place — the bottom of the page. *"if it saves you a weekend, star it on GitHub."* This is the only spot the page may sound like a person.
- Explain the tradeoff you chose, not just the benefit:
  > "It is an MIT-licensed library, not a provider: it sends through your own account and charges nothing per message."
  > "Your application owns tenant authorization and state. The provider remains the source of truth."
- Never apologise for a limit. State it and move on. *"4 vCPU, 8 GiB, five runs — too few for a statistical ranking, so read the times as descriptive."*

---

## Banned vocabulary

| Banned | Use instead |
|---|---|
| seamless, effortless, frictionless | the actual number of steps: "two commands" |
| powerful, robust, enterprise-grade | what it handles: "12 providers, 4M ops/sec" |
| blazing fast, lightning fast | the measurement: "340ms cold start" |
| cutting-edge, state-of-the-art, next-gen | the version or the standard: "OpenTelemetry-compatible" |
| simply, just, easily | delete; if it were simple the page wouldn't need to say so |
| best-in-class, world-class | the ranking and its source |
| revolutionary, game-changing | delete |
| "could potentially", "may allow", "can be used to" | either it does the thing or the sentence goes |
| "we're excited", "thrilled to announce" | changelog |

Also banned: exclamation marks anywhere; em-dash-heavy rhythm that reads as generated prose; the tricolon-with-adjective pattern ("fast, flexible, and secure").

---

## Worked rewrite

**Before** (generic SaaS):
> ## Powerful email infrastructure
> Seamlessly send emails with our robust, enterprise-grade platform. Trusted by thousands of developers worldwide.

**After**:
> ## Email for TypeScript apps.
> One typed `send()` call. Use the provider account you already have.
>
> ### One call
> Write the email once. Any of the 27 adapters sends it.
>
> ### Adapters
> Keep your provider account and API key. Your send calls stay the same when you switch.

Why it works: names the audience, states the unit (`send()`), removes a fear ("keep your account"), replaces "thousands of developers" with a countable 27, and every heading has a refusal clause.
