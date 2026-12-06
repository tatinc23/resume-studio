#!/usr/bin/env bash
# Allowlist build for the public Resume Studio site (Cloudflare Pages project: resume-studio).
# Copies the two self-contained pages into dist/ and refuses to build if private
# data appears there. Every example on this site is fictional.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir dist
cp index.html playbook.html dist/
cat > dist/_headers <<'H'
/
  Cache-Control: no-cache
/*.html
  Cache-Control: no-cache
/*
  X-Content-Type-Options: nosniff
  Referrer-Policy: strict-origin-when-cross-origin
H
# Guard: fail if private data leaks into the public build. The patterns below are
# only generic examples. Maintainers add their own private patterns (employer
# names, towns, handles, client names) in EITHER of these places, never in this
# file or in a commit:
#   1. a gitignored file named .private-guard in the repo root, one pattern per line, or
#   2. the PRIVATE_GUARD_PATTERNS environment variable (CI reads it from a repo secret).
# Add to your private lists; never remove from them.
SAMPLE='janedoe|acme\.corp|555-0100|sample\.invalid'
PRIVATE="$(cat .private-guard 2>/dev/null | grep -v '^[[:space:]]*$' | grep -v '^[[:space:]]*#' | paste -sd'|' - || true)"
EXTRA="${PRIVATE_GUARD_PATTERNS:-}"
PATTERNS="$SAMPLE"
[ -n "$PRIVATE" ] && PATTERNS="$PATTERNS|$PRIVATE"
[ -n "$EXTRA" ] && PATTERNS="$PATTERNS|$EXTRA"
# The repo's own public address contains the org name, which may also be one
# of the maintainer's private patterns. That one literal string is exempt;
# every other match still fails the build.
REPO_URL='github.com/tatinc23/resume-studio'
if grep -rliE "$PATTERNS" dist; then
  LEAKS="$(grep -rnoiE ".{0,40}($PATTERNS).{0,40}" dist | grep -vF "$REPO_URL" || true)"
  if [ -n "$LEAKS" ]; then
    printf '%s\n' "$LEAKS" >&2
    echo "ABORT: private data found in dist/" >&2; exit 1
  fi
fi
echo "dist/ ready: $(ls dist | tr '\n' ' ')"
# Deploy:
#   npx wrangler pages deploy dist --project-name resume-studio --branch main --commit-dirty=true
