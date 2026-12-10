#!/usr/bin/env bash
# Fail if the package still claims to support OCaml < 5.3.
# Past mistake: dune-project/opam allowed (>= 4.14) after effect-handler and
# Domain/Atomic exercises landed. Those files do not parse/link on 4.14
# (effect pattern syntax error; Unbound module Domain), so the floor must be 5.3+.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

fail=0

if grep -nE '\(ocaml \(>= 4\.|ocaml \(>= [01234]\.' dune-project; then
  echo "error: dune-project OCaml floor is too low; require (ocaml (>= 5.3))" >&2
  fail=1
fi

if ! grep -qF '(ocaml (>= 5.3))' dune-project; then
  echo "error: dune-project must declare (ocaml (>= 5.3))" >&2
  fail=1
fi

if grep -nE '"ocaml" \{>= "4\.|"ocaml" \{>= "[01234]\.' ocalf.opam; then
  echo "error: ocalf.opam OCaml floor is too low; require {>= \"5.3\"}" >&2
  fail=1
fi

if ! grep -qF '"ocaml" {>= "5.3"}' ocalf.opam; then
  echo "error: ocalf.opam must declare \"ocaml\" {>= \"5.3\"}" >&2
  fail=1
fi

if ! grep -qF 'OCaml 5.3+' README.md; then
  echo "error: README.md must state that OCaml 5.3+ is required" >&2
  fail=1
fi

# Keep the proof artifacts in-tree as comments above; also assert the course
# still contains the features that forced the floor.
if ! grep -q 'effect (' solutions/47_effect_handlers/effect_handlers1.ml; then
  echo "error: expected effect-handler syntax in solutions/47_effect_handlers/effect_handlers1.ml" >&2
  fail=1
fi
if ! grep -q 'Domain\.spawn' solutions/48_domains_atomics/domains_atomics1.ml; then
  echo "error: expected Domain.spawn in solutions/48_domains_atomics/domains_atomics1.ml" >&2
  fail=1
fi

if [[ "$fail" -ne 0 ]]; then
  exit 1
fi

echo "ok: OCaml floor is 5.3+ (matches effect/domain exercises)"
