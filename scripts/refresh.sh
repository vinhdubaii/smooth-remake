#!/usr/bin/env bash
# Write the commits made in build/smooth back into patches/, one file for each commit.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/build/smooth"

if [ ! -d "$SRC/.git" ]; then
  echo "No build/smooth. Run scripts/prepare.sh first." >&2
  exit 1
fi
if [ -n "$(git -C "$SRC" status --porcelain)" ]; then
  echo "build/smooth has changes that are not committed. Commit them first." >&2
  exit 1
fi
if [ "$(git -C "$SRC" rev-list --count upstream-base..HEAD)" -eq 0 ]; then
  echo "No commits after upstream-base; patches/ is left as it is." >&2
  exit 1
fi

mkdir -p "$ROOT/patches"
rm -f "$ROOT"/patches/*.patch
git -C "$SRC" format-patch --quiet --zero-commit --no-signature --full-index --binary \
  -o "$ROOT/patches" upstream-base..HEAD
ls "$ROOT/patches"
