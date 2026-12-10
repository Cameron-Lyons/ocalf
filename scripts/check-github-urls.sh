#!/usr/bin/env bash
# Fail if repo metadata still points at the wrong GitHub owner.
# Past mistake: README/dune-project/opam used cameronlyons/ocalf, which 404s;
# the real repo is Cameron-Lyons/ocalf (git ls-remote / HTTPS both fail on the old owner).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

EXPECTED_OWNER_REPO='Cameron-Lyons/ocalf'
WRONG_OWNER_REPO='cameronlyons/ocalf'
FILES=(README.md dune-project ocalf.opam)

fail=0

if matches=$(grep -nF "$WRONG_OWNER_REPO" "${FILES[@]}" || true); then
  if [[ -n "$matches" ]]; then
    echo "error: found stale GitHub owner '$WRONG_OWNER_REPO' (repo 404s; use '$EXPECTED_OWNER_REPO'):" >&2
    echo "$matches" >&2
    fail=1
  fi
fi

for f in "${FILES[@]}"; do
  if ! grep -qF "$EXPECTED_OWNER_REPO" "$f"; then
    echo "error: $f must mention '$EXPECTED_OWNER_REPO'" >&2
    fail=1
  fi
done

if [[ "$fail" -ne 0 ]]; then
  exit 1
fi

echo "ok: GitHub URLs use $EXPECTED_OWNER_REPO"
