#!/usr/bin/env bash
# Fail if the progress state file written by ocalf is not gitignored.
# Past mistake: progress moved from .ocalf-progress to .ocalf-state.toml in the
# comprehensive update, but .gitignore was left pointing at the old name, so
# learner state can be committed accidentally.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

STATE_FILE='.ocalf-state.toml'

if ! grep -q "state_path = Filename.concat root \"${STATE_FILE}\"" lib/config.ml; then
  echo "error: lib/config.ml no longer uses state file '${STATE_FILE}'; update this check" >&2
  exit 1
fi

if ! git check-ignore -q "$STATE_FILE"; then
  echo "error: '${STATE_FILE}' is not ignored by git (add it to .gitignore; leftover .ocalf-progress is not enough)" >&2
  exit 1
fi

echo "ok: ${STATE_FILE} is gitignored"
