#!/usr/bin/env bash
# Clone the pinned upstream commit into build/smooth and apply patches/ on top of it.
#   scripts/prepare.sh [--force]
# UPSTREAM_COMMIT from the environment wins over upstream.env.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/build/smooth"

wanted="${UPSTREAM_COMMIT:-}"
. "$ROOT/upstream.env"
UPSTREAM_COMMIT="${wanted:-$UPSTREAM_COMMIT}"

if [ -e "$SRC" ]; then
  if [ "${1:-}" != "--force" ]; then
    echo "build/smooth is already there. Run scripts/refresh.sh to keep your work, then use --force." >&2
    exit 1
  fi
  rm -rf "$SRC"
fi

git clone --quiet --no-checkout -c core.autocrlf=false -c core.eol=lf "$UPSTREAM_REPO" "$SRC"
git -C "$SRC" checkout --quiet --detach "$UPSTREAM_COMMIT"
# Where our commits begin; refresh.sh counts from here.
git -C "$SRC" tag -f upstream-base >/dev/null

shopt -s nullglob
patches=("$ROOT"/patches/*.patch)
if [ ${#patches[@]} -gt 0 ]; then
  GIT_COMMITTER_NAME="${GIT_COMMITTER_NAME:-smooth-remake}" \
  GIT_COMMITTER_EMAIL="${GIT_COMMITTER_EMAIL:-smooth-remake@localhost}" \
    git -C "$SRC" -c commit.gpgsign=false am --3way "${patches[@]}"
fi
echo "Ready: build/smooth at ${UPSTREAM_COMMIT:0:7} with ${#patches[@]} patch(es)."
