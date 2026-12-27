#!/usr/bin/env bash
# Whether the commit checked out is still the head of an integration branch.
# Usage: still-head.sh <branch>
# Prints "still=true" or "still=false", and says so when it isn't.
set -euo pipefail

branch=${1:?branch}
sha=$(git rev-parse HEAD)
head=$(git ls-remote origin "refs/heads/$branch" | cut -f1)
if [[ $sha == "$head" ]]; then
  echo "still=true"
else
  echo "::notice::${sha:0:7} is no longer the head of $branch, so this step changes nothing" >&2
  echo "still=false"
fi
