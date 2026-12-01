#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)

for plugin in my-codex my-agy my-omp; do
  rsync -a --copy-links --delete \
    --filter='P agents/' \
    "$root/skills/" \
    "$root/plugins/$plugin/skills/"
done
