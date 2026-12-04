#!/usr/bin/env bash
# audit-page.sh — mechanical compliance check for the OpenCore Standard.
#
#   bash scripts/audit-page.sh path/to/index.html [more.html ...]
#
# Checks structure, copy hygiene, and markup affordances.
# It cannot judge density, hero quality, or whether a claim is true —
# run references/checklist.md for those.
#
# Exit 0 = no FAIL. Exit 1 = at least one FAIL.

set -uo pipefail

fail=0
warn=0

c_red=$'\033[31m'; c_yel=$'\033[33m'; c_grn=$'\033[32m'; c_dim=$'\033[2m'; c_0=$'\033[0m'
if [ ! -t 1 ]; then c_red=""; c_yel=""; c_grn=""; c_dim=""; c_0=""; fi

ok()   { printf '  %sPASS%s %s\n' "$c_grn" "$c_0" "$1"; }
bad()  { printf '  %sFAIL%s %s\n' "$c_red" "$c_0" "$1"; fail=$((fail+1)); }
wrn()  { printf '  %sWARN%s %s\n' "$c_yel" "$c_0" "$1"; warn=$((warn+1)); }
note() { printf '       %s%s%s\n' "$c_dim" "$1" "$c_0"; }

check_file() {
  local f="$1"
  printf '\n%s== %s%s\n' "$c_dim" "$f" "$c_0"

  if [ ! -f "$f" ]; then bad "file not found"; return; fi
  local s
  s="$(tr -d '\000' < "$f")"

  # Strip comments and script bodies so copy checks look at visible text only.
  local visible
  visible="$(printf '%s' "$s" \
    | sed -e 's/<script[^>]*>.*<\/script>//gI' \
          -e 's/<!--.*-->//g' \
          -e 's/<style[^>]*>.*<\/style>//gI')"

  local plain
  plain="$(printf '%s' "$visible" | sed -e 's/<[^>]*>/ /g')"

  # ---- structure ----
  local h1s
  h1s=$(printf '%s' "$visible" | grep -oi '<h1[ >]' | wc -l | tr -d ' ')
  if [ "$h1s" -eq 1 ]; then ok "exactly one <h1>"
  elif [ "$h1s" -eq 0 ]; then bad "no <h1> found"
  else bad "$h1s <h1> elements (must be exactly one)"; fi

  printf '%s' "$visible" | grep -qi '<main' && ok "has <main> landmark" || bad "missing <main> landmark"
  printf '%s' "$visible" | grep -qi '<footer' && ok "has <footer>" || wrn "no <footer> (family/tool links missing?)"
  printf '%s' "$visible" | grep -qi 'viewport' && ok "viewport meta present" || bad "missing viewport meta"

  # ---- required sections (heuristic: look for the concept, not the markup) ----
  if printf '%s' "$plain" | grep -qiE '(limit|does not|doesn.t|not promise|what breaks|caveat|fallback|fails|throws)'; then
    ok "limits section present"
  else
    bad "no limits section — this is non-negotiable"
    note "look for a table or list of: when X, what happens, why"
  fi

  if printf '%s' "$plain" | grep -qiE '(view source|github|source)'; then ok "source link present"; else wrn "no source/GitHub link"; fi

  # ---- copy hygiene ----
  local banned='seamless|effortless|frictionless|blazing|lightning[- ]fast|cutting[- ]edge|state[- ]of[- ]the[- ]art|next[- ]gen|best[- ]in[- ]class|world[- ]class|revolutionary|game[- ]chang|enterprise[- ]grade|robust|powerful'
  local hits
  hits=$(printf '%s' "$plain" | grep -oiE "$banned" | sort -u | tr '\n' ' ')
  if [ -z "$hits" ]; then ok "no banned superlatives"; else
    bad "banned words: $hits"
    note "see references/copy.md — replace with a number, a name, or a mechanism"
  fi

  if printf '%s' "$plain" | grep -q '!'; then
    wrn "exclamation mark in visible copy"
  else ok "no exclamation marks"; fi

  if printf '%s' "$plain" | grep -qiE 'could potentially|may allow|can be used to'; then
    bad "hedged claim (could potentially / may allow / can be used to)"
  else ok "no hedged claims"; fi

  # ---- entry action ----
  if printf '%s' "$s" | grep -qiE '(data-copy|install|npm i |npm install|bun add|pnpm add|yarn add|brew install|docker run|curl )'; then
    ok "entry action present in markup"
  else
    wrn "no install/download/curl affordance detected"
    note "benchmark pages legitimately have none — confirm the product type"
  fi

  # ---- accessibility / robustness ----
  if printf '%s' "$s" | grep -qi 'role="status"'; then ok "copy feedback uses a live region"; else wrn "no aria-live/role=status for copy feedback"; fi
  if printf '%s' "$s" | grep -qi 'focus-visible'; then ok "focus-visible styles present"; else wrn "no :focus-visible rule (may come from tokens.css)"; fi
  if printf '%s' "$s" | grep -qi 'prefers-reduced-motion'; then ok "prefers-reduced-motion honoured"
  else wrn "no prefers-reduced-motion (may come from tokens.css)"; fi
  if printf '%s' "$s" | grep -qi 'font-display'; then ok "font-display declared"
  else wrn "no font-display (check tokens.css)"; fi

  local imgs_noalt
  imgs_noalt=$(printf '%s' "$s" | grep -oiE '<img[^>]*>' | grep -vic 'alt=')
  if [ "$imgs_noalt" -eq 0 ]; then ok "every <img> has alt"
  else bad "$imgs_noalt <img> without alt"; fi

  # ---- ground sanity ----
  if printf '%s' "$s" | grep -qE '#000000|#000\b|:\s*black'; then
    wrn "pure black (#000) found — tint the ground"
  fi
  if printf '%s' "$s" | grep -qE '#ffffff\b|#fff\b'; then
    wrn "pure white (#fff) found — tint it (#fbf8f3, #f7f5f0)"
  else ok "no pure-black/white ground detected"; fi

  # ---- dialect ----
  if printf '%s' "$s" | grep -qi 'data-dialect'; then
    local d
    d=$(printf '%s' "$s" | grep -oiE 'data-dialect="[a-z]+"' | head -1 | sed -E 's/.*"([a-z]+)"/\1/')
    case "$d" in
      editorial|paper|instrument|data) ok "dialect declared: $d" ;;
      *) wrn "unknown dialect value: ${d:-none}" ;;
    esac
  else
    wrn "no data-dialect — confirm tokens.css is wired"
  fi
}

for arg in "$@"; do check_file "$arg"; done

printf '\n%s----------------------------------------%s\n' "$c_dim" "$c_0"
if [ "$fail" -eq 0 ]; then
  printf '%s%s PASS%s  %d warning(s)\n' "$c_grn" "$(printf '\u2713')" "$c_0" "$warn"
else
  printf '%s%s FAIL%s  %d failure(s), %d warning(s)\n' "$c_red" "$(printf '\u2717')" "$c_0" "$fail" "$warn"
fi
printf 'Next: references/checklist.md section A (judgement calls the script cannot see).\n'
[ "$fail" -eq 0 ]
