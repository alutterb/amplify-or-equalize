#!/bin/sh
# Send one chunk to the reviewer and save its review.
#
# Usage, from the repo root:
#   SOURCES_DIR=<folder of saved source texts> loop/review.sh <chunk.md> <round> [context files...]
#   SOURCES_DIR=<folder of saved source texts> loop/review.sh <write-up.md> heldout [context files...]
#
# The reviewer is Gemini 4 Neon at xhigh effort, reached through OpenRouter and run by
# OpenCode as the read-only agent in loop/reviewer-opencode.json (it can read, grep and
# glob, and run `lake build`; it cannot edit). Each round is a new session. It is given the
# reviewer instructions, then the chunk, this round's Lean build log, the list of commits, the
# anchor table, the quote check and the context files, and nothing else. The review is written
# once to reviews/<chunk name>-round<round>.md and never edited.
#
# The contents of those files go into the message itself. The reviewer could open each one
# with its own tools, but every tool call sends the whole conversation again, so that costs
# several times as much. It keeps its tools for anything else it wants to check.
#
# The saved source texts are kept outside this repository, because most are under copyright.
# SOURCES_DIR names their folder, one subfolder per source key.
#
# The held-out read. With the word `heldout` in place of the round, the same message goes once
# to a different model: Claude Opus 5.5 at high effort, run by Claude Code with read-only tools
# (it can read, grep and glob, and cannot run anything). Its read is advisory and is written to
# reviews/<name>-heldout.md.
set -eu

LEAN_ROOT=AmplifyOrEqualize
: "${SOURCES_DIR:?set SOURCES_DIR to the folder that holds the saved source texts}"

chunk=$1
round=$2
shift 2
for file in "$chunk" "$@"; do
  [ -f "$file" ] || { echo "no such file: $file" >&2; exit 1; }
done
if [ "$round" = heldout ]; then
  name="$(basename "$chunk" .md)-heldout"
else
  name="$(basename "$chunk" .md)-round$round"
fi
out="reviews/$name.md"
log="reviews/$name-lake-build.txt"
commits="reviews/$name-commits.txt"
anchors="reviews/$name-anchors.txt"
quotes="reviews/$name-quotes.txt"

if [ -e "$out" ]; then
  echo "$out already exists; a review is never overwritten" >&2
  exit 1
fi
mkdir -p reviews

# A full write-up is read cold, with its own instructions. The chunks of the economics round
# (chunks/e00-plan.md onward) and its write-up, economics.md, have instructions of their own.
case "$chunk" in
  paper.md) prompt=loop/reviewer-prompt-paper.md ;;
  economics.md) prompt=loop/reviewer-prompt-economics-paper.md ;;
  chunks/e[0-9]*) prompt=loop/reviewer-prompt-economics.md ;;
  *) prompt=loop/reviewer-prompt.md ;;
esac

# Put the Lean toolchain named in lean/lean-toolchain on PATH, so that
# `lake build --dir=lean` works from the repo root, for this script and for the reviewer.
PATH="$(dirname "$(cd lean && "$HOME/.elan/bin/elan" which lake)"):$PATH"
export PATH

# Everything saved goes through this: strip terminal colour codes, turn this machine's
# absolute paths into repo-relative ones, and drop the list of this machine's own tool rules
# that OpenCode prints when the reviewer tries a command it is not allowed to run.
clean() {
  sed -e 's/\x1b\[[0-9;]*m//g' -e "s|$PWD/||g" -e "s|$PWD|.|g" -e "s|$HOME|~|g" \
      -e 's/Here are some of the relevant rules \[.*\]/(rule list omitted)/'
}

# Record the Lean build as it stands for this round.
lake build --dir=lean 2>&1 | clean > "$log"

# The anchor table: the exact statement of every Lean name the chunk cites and the ledger entry
# of every source key it cites. Then the quote check: every quoted passage of the chunk, looked
# for in the saved source texts.
loop/anchors.sh "$chunk" "$LEAN_ROOT" | clean > "$anchors"
python3 -I loop/check_quotes.py "$chunk" "$SOURCES_DIR" 8 | tail -n 20 | clean > "$quotes"

# Record the commits as they stand for this round, oldest first: short hash, time in UTC, subject.
# The reviewer cannot run git, and it needs the order of the commits to check what was written
# before what. The times are those of the machine that made the commits.
TZ=UTC git log --reverse --date=format-local:'%Y-%m-%d %H:%M UTC' --format='%h  %ad  %s' > "$commits"

message="$(cat "$prompt")

File to review: $chunk
Review round: $round
Lean build log for this round: $log
Commits so far, oldest first: $commits
Anchor table: $anchors
Quote check: $quotes
Context files: $*"

# Print one file under a line that names its path.
show() {
  case "$1" in
    *.ipynb)
      echo "===== $1 (its cells and their text outputs; the figures saved inside it are left out) ====="
      python3 -I loop/notebook_text.py "$1" ;;
    *.png)
      echo "===== $1 (an image, not shown here; open it if you need to see it) =====" ;;
    *)
      echo "===== $1 ====="
      cat "$1" ;;
  esac
  echo
}

# For the write-up: the number of words in each part, so a part over its budget shows. A word
# is a token with a letter or a digit in it, so table rules and list dashes are not counted.
part_words() {
  awk '
    function flush() {
      printf "%6d  %s\n", words, title
      if (title ~ /^## Appendix/) appendix = 1
      if (!appendix) main += words
    }
    BEGIN { title = "(title and note, before the first heading)" }
    /^## / { flush(); title = $0; words = 0; next }
    { for (i = 1; i <= NF; i++) if ($i ~ /[A-Za-z0-9]/) words++ }
    END { flush(); printf "%6d  parts 1 to 12 together (everything before the appendix)\n", main }
  ' "$1"
}

# Print the second part of the message: the file under review, then everything that goes with it.
contents() {
  if [ "$chunk" = paper.md ] || [ "$chunk" = economics.md ]; then
    echo "Words in each part of $chunk (the line of a heading is not counted, nor is a token with no letter or digit in it, such as a table rule):"
    part_words "$chunk"
    echo
  fi
  echo "The contents of the files named above follow, each under a line with its path, so you do"
  echo "not need to open them. The file under review has line numbers added. You can still open"
  echo "any other file."
  echo
  echo "===== $chunk (with line numbers) ====="
  nl -ba -w1 -s': ' "$chunk"
  echo
  for file in "$log" "$commits" "$anchors" "$quotes" "$@"; do
    show "$file"
  done
}

# `opencode run` adds what it reads on stdin to the end of the message, so the instructions come
# first and the files after them. A message this long does not fit on a command line.
# The session is given a title. Without one, OpenCode sends the whole message to a second, smaller
# model as well, to ask it for a title. That request is still running when the review request
# arrives, and the reviewer's provider counts the two together against the account's credit.
# OpenCode caps a reply at 32,000 output tokens unless told otherwise, and the reviewer's thinking
# counts toward that, so the cap is raised to the model's own limit.
raw=$(mktemp)
if [ "$round" = heldout ]; then
  # The whole message goes in on stdin. The user's own settings are left out, so that no hook,
  # plugin or personal instruction reaches the reader, and nothing is kept of the session.
  { printf '%s\n\n' "$message"; contents "$@"; } |
  claude -p --model claude-opus-5-5 --effort high --tools "Read,Grep,Glob" \
    --permission-prompts none --strict-mcp-config --disable-slash-commands \
    --setting-sources project --no-session-persistence \
    2>&1 | clean > "$raw"
else
  contents "$@" |
  OPENCODE_DISABLE_CLAUDE_CODE=1 OPENCODE_DISABLE_EXTERNAL_SKILLS=1 \
  OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=65536 \
  OPENCODE_CONFIG_CONTENT="$(cat loop/reviewer-opencode.json)" \
    opencode run --pure --agent reviewer --model openrouter/google/gemini-4-neon --variant xhigh \
    --title "Review of $chunk, round $round" "$message" \
    2>&1 | clean > "$raw"
fi

# Keep the output as a review only if the reviewer finished with a score.
if ! grep -q '^SCORE:' "$raw"; then
  echo "no SCORE line; the raw output is in $raw and ends:" >&2
  tail -n 15 "$raw" >&2
  exit 1
fi
mv "$raw" "$out"
grep '^SCORE:' "$out" | tail -n 1
