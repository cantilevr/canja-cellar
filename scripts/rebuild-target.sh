#!/usr/bin/env bash
# The commit a rebuild releases: an integration branch's head (doc-6, Rebuilds).
# Usage: rebuild-target.sh <branch>, in a checkout whose origin is this repo.
# Prints the head's full SHA.
set -euo pipefail

branch=$1

fail() {
  echo "::error::$1" >&2
  exit 1
}

if [[ ! $branch =~ ^[^/]+/[^/]+$ || $branch == refs/* || $branch == canja-* || $branch == renovate/* ]]; then
  fail "$branch is not an integration branch: give one named <a>/<b>, never main, a task branch or a Renovate branch"
fi

# ls-remote matches a pattern by its tail, so x/refs/heads/<branch> would match too: keep the exact ref.
sha=$(git ls-remote --heads origin "refs/heads/$branch" | awk -v ref="refs/heads/$branch" '$2 == ref { print $1 }')
[[ -n $sha ]] || fail "no branch $branch in this repo"

echo "$sha"
