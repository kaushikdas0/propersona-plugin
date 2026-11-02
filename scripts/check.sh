#!/usr/bin/env bash
# Guard for the ProPersona Claude plugin. Scans every file except itself and .git.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
bad() { echo "FAIL: $1" >&2; fail=1; }

files=$(find . -type f -not -path './.git/*' -not -path './scripts/check.sh')

for f in $files; do
  case "$f" in ./assets/*) continue;; esac
  if LC_ALL=C grep -q $'\xe2\x80\x94' "$f"; then bad "em dash in $f"; fi
  for s in 'ppk_' 'ppat_' 'pprt_' 'Authorization' 'client_secret' 'BEGIN PRIVATE KEY'; do
    if grep -qF -- "$s" "$f"; then bad "forbidden string '$s' in $f"; fi
  done
  if grep -qiwE 'plan|plans|pricing|upgrade|upgrades|subscribe|premium' "$f"; then bad "upgrade word in $f"; fi
  if [ "$(wc -c < "$f")" -gt 262144 ]; then bad "file over 256 KiB: $f"; fi
done

# Tool names in skills must be one of the five registered names.
allowed="get_profile list_stories get_story get_agent_knowledge get_cv"
for f in $(find skills -name SKILL.md); do
  for w in $(grep -oE '`[a-z]+(_[a-z]+)+`' "$f" | tr -d '`' | sort -u); do
    case " $allowed " in *" $w "*) ;; *) bad "unknown tool name '$w' in $f";; esac
  done
done

# Connector URL.
url=$(grep -oE '"url": *"[^"]*"' .mcp.json | sed -E 's/.*"(https[^"]*)"/\1/')
[ "$url" = "https://mypropersona.com/api/mcp" ] || bad ".mcp.json url is '$url'"
if grep -q '"headers"' .mcp.json; then bad ".mcp.json has headers"; fi

# Official validator when available.
if command -v claude >/dev/null 2>&1; then
  if claude plugin validate . ; then echo "claude plugin validate: ok"; else bad "claude plugin validate failed"; fi
else
  echo "claude plugin validate: CLI not available"
fi

[ "$fail" -eq 0 ] && echo "check ok"
exit "$fail"
