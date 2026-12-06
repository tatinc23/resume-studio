#!/usr/bin/env bash
# Allowlist build for the public Resume Studio site (Cloudflare Pages project: resume-studio).
# Copies the two self-contained pages into dist/ and refuses to build if private
# data appears there. Every example on this site is fictional.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir dist
cp index.html playbook.html dist/
# Brand assets (sources in brand/ in the public repo).
cp favicon.svg favicon.ico apple-touch-icon.png icon-192.png icon-512.png icon-maskable-512.png site.webmanifest og-image.png dist/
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
# Join one-pattern-per-line input (the file, or the CI secret) into a single a|b|c pattern.
join_patterns() { grep -v '^[[:space:]]*$' | grep -v '^[[:space:]]*#' | tr '\n' '|' | sed -e 's/||*/|/g' -e 's/^|//' -e 's/|$//'; }
PRIVATE="$( { cat .private-guard 2>/dev/null || true; } | join_patterns || true)"
EXTRA="$(printf '%s\n' "${PRIVATE_GUARD_PATTERNS:-}" | join_patterns || true)"
PATTERNS="$SAMPLE"
[ -n "$PRIVATE" ] && PATTERNS="$PATTERNS|$PRIVATE"
[ -n "$EXTRA" ] && PATTERNS="$PATTERNS|$EXTRA"
# The repo's own public address contains the org name, which may also be one of the
# maintainer's private patterns. That one address is removed before scanning, so it
# can't hide any other match next to it; every other match still fails the build.
REPO_URL_RE='github\.com/tatinc23/resume-studio'
set +e
LEAKS="$(cat dist/index.html dist/playbook.html dist/site.webmanifest | sed -E "s#${REPO_URL_RE}##g" | grep -noiE ".{0,40}(${PATTERNS}).{0,40}")"
rc=$?
set -e
if [ "$rc" -eq 2 ]; then echo "ABORT: the guard patterns are invalid, so nothing could be checked." >&2; exit 1; fi
if [ "$rc" -eq 0 ]; then printf '%s\n' "$LEAKS" >&2; echo "ABORT: private data found in dist/" >&2; exit 1; fi
echo "dist/ ready: $(ls dist | tr '\n' ' ')"
# Deploy:
#   npx wrangler pages deploy dist --project-name resume-studio --branch main --commit-dirty=true
