#!/bin/sh
# Print, for one chunk, the exact statement of every Lean name it cites and the ledger entry of
# every source key it cites, so the reviewer can set each sentence beside what backs it.
#
# Usage, from the repo root:  loop/anchors.sh <chunk.md> <Lean root module>
set -eu
chunk=$1
root=$2

echo "## Lean names cited in $chunk"
echo
# Every `code span` that looks like a Lean name. A span that is not a name in this project
# (a file name, a variable) prints "unknown identifier"; for a cited theorem that is a finding.
names=$(grep -o '`[^`]*`' "$chunk" | tr -d '`' | grep -E "^[A-Za-z_][A-Za-z0-9_.'₀-₉]*$" |
  grep -v -E '\.(md|lean|py|sh|txt|json|csv|ipynb)$' | sort -u)
tmp=$(mktemp --suffix=.lean)
{
  echo "import $root"
  # The project's declarations live in a namespace with the root module's name.
  echo "open $root"
  for n in $names; do
    echo "#eval IO.println \"===== $n\""
    echo "#check @$n"
  done
} > "$tmp"
(cd lean && lake env lean "$tmp" 2>&1) | sed -e "s|$tmp:[0-9]*:[0-9]*: ||"
rm -f "$tmp"

echo
echo "## Ledger entries for the source keys cited in $chunk"
echo
for key in $(grep -o '\[[A-Za-z][A-Za-z0-9-]*\]' "$chunk" | sort -u | tr -d '[]'); do
  awk -v h="### [$key]" '$0 == h {p = 1; print; next} /^##/ {p = 0} p' sources/ledger.md |
    grep . || echo "### [$key]: no entry in sources/ledger.md"
  echo
done
