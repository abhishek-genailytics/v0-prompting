#!/usr/bin/env bash
# format-prompt.sh
#
# Formats raw user brief inputs into the canonical v0 three-input prompt template.
# Called by the skill when the user provides structured inputs and wants a clean,
# copy-paste-ready prompt formatted consistently.
#
# Usage:
#   ./format-prompt.sh \
#     --surface "Build a pricing page with three tiers..." \
#     --who "a finance lead at a 50-person startup" \
#     --moment "after a successful 14-day trial" \
#     --outcome "to decide whether Pro covers the team" \
#     --platform "desktop-first, responsive" \
#     --tone "confident, editorial, not salesy" \
#     --layout "three-column cards, middle elevated, FAQ below"

set -euo pipefail

SURFACE=""
WHO=""
MOMENT=""
OUTCOME=""
PLATFORM=""
TONE=""
LAYOUT=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --surface)  SURFACE="$2";  shift 2 ;;
    --who)      WHO="$2";      shift 2 ;;
    --moment)   MOMENT="$2";   shift 2 ;;
    --outcome)  OUTCOME="$2";  shift 2 ;;
    --platform) PLATFORM="$2"; shift 2 ;;
    --tone)     TONE="$2";     shift 2 ;;
    --layout)   LAYOUT="$2";   shift 2 ;;
    *) echo "Unknown flag: $1" >&2; exit 1 ;;
  esac
done

# Validate required fields
missing=()
[[ -z "$SURFACE" ]] && missing+=("--surface")
[[ -z "$WHO" ]]     && missing+=("--who")
[[ -z "$MOMENT" ]]  && missing+=("--moment")
[[ -z "$OUTCOME" ]] && missing+=("--outcome")

if [[ ${#missing[@]} -gt 0 ]]; then
  echo "Missing required flags: ${missing[*]}" >&2
  echo "Required: --surface, --who, --moment, --outcome" >&2
  echo "Optional: --platform, --tone, --layout" >&2
  exit 1
fi

# Default optional fields
[[ -z "$PLATFORM" ]] && PLATFORM="responsive"
[[ -z "$TONE" ]]     && TONE="minimal, editorial"
[[ -z "$LAYOUT" ]]   && LAYOUT="standard single-column"

# Output the formatted prompt
cat <<EOF
${SURFACE}

Used by ${WHO},
in the moment ${MOMENT},
to ${OUTCOME}.

Constraints:
- Platform: ${PLATFORM}
- Visual tone: ${TONE}
- Layout: ${LAYOUT}
EOF
