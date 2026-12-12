#!/usr/bin/env bash
# Applies core/patches/*.patch to the core/Clash.Meta checkout; a patch that is already in place is skipped.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
core="$root/core/Clash.Meta"
for patch in "$root"/core/patches/*.patch; do
  if git -C "$core" apply -R --check "$patch" 2>/dev/null; then
    echo "already applied: $(basename "$patch")"
  else
    git -C "$core" apply "$patch"
    echo "applied: $(basename "$patch")"
  fi
done
