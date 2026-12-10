#!/usr/bin/env bash
# Fail if CodeQL Actions are pinned to patch/minor tags.
# Past mistake: pinning github/codeql-action to v4.x.y produced a steady stream of
# Dependabot bump PRs (10+ merged/closed) without changing workflow behavior.
# Keep major tags only (e.g. @v4), matching actions/checkout@v7 in the same file.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

WF='.github/workflows/codeql-actions.yml'
if [[ ! -f "$WF" ]]; then
  echo "error: missing $WF" >&2
  exit 1
fi

if grep -nE 'uses:[[:space:]]*github/codeql-action/[^@]+@v[0-9]+\.[0-9]+' "$WF"; then
  echo "error: pin github/codeql-action to a major tag only (e.g. @v4), not @v4.x.y" >&2
  exit 1
fi

if ! grep -qE 'uses:[[:space:]]*github/codeql-action/[^@]+@v[0-9]+[[:space:]]*$' "$WF"; then
  echo "error: expected at least one github/codeql-action/*@vN major pin in $WF" >&2
  exit 1
fi

echo "ok: CodeQL Actions use major-version pins"
