#!/bin/sh
# Deterministic, isolated merge-conflict proof. No remotes or personal repositories.
set -eu
scratch_dir=$(mktemp -d "${TMPDIR:-/tmp}/kode-merge.XXXXXX")
if [ "${1:-}" != --prepare ]; then trap 'rm -rf "$scratch_dir"' EXIT HUP INT TERM; fi
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null LC_ALL=C
export GIT_AUTHOR_DATE='2026-11-30T00:00:00Z'
export GIT_COMMITTER_DATE='2026-11-30T00:00:00Z'
cd "$scratch_dir"
git init -q -b main
git config user.name 'Aang Example'
git config user.email 'aang@example.invalid'
git config merge.conflictStyle merge
git config rerere.enabled false
printf 'Delivery: Friday\n' > cabbages.txt
git add cabbages.txt
git commit -qm 'Initial cabbage delivery plan'
git switch -qc experiment
git config user.name 'Toph Example'
git config user.email 'toph@example.invalid'
printf 'Delivery: Tuesday\n' > cabbages.txt
git add cabbages.txt
git commit -qm 'Experiment plan'
git switch -q main
git config user.name 'Aang Example'
git config user.email 'aang@example.invalid'
printf 'Delivery: Monday\n' > cabbages.txt
git add cabbages.txt
git commit -qm 'Main plan'
if [ "${1:-}" = --prepare ]; then
 printf 'Prepared practice folder: %s\n' "$scratch_dir"
 printf 'Enter it with: cd %s\n' "$scratch_dir"
 printf 'On main; experiment has Tuesday, main has Monday. Run git merge experiment.\n'
 exit 0
fi
before_merge=$(git rev-parse HEAD)
test -z "$(git status --porcelain)"
printf '\n=== MERGE STOPS FOR A DECISION ===\n'
git branch --show-current
if git merge experiment; then
  printf 'FAIL: expected a conflict\n' >&2
  exit 1
fi
git status --short
cat cabbages.txt
printf '\n=== ABORT BEFORE RESOLVING ===\n'
git merge --abort
cat cabbages.txt
git status --short
test "$(git rev-parse HEAD)" = "$before_merge"
test -z "$(git status --porcelain)"
printf 'PASS: abort restored clean main and its original tip\n'
printf '\n=== RETRY THE SAME MERGE ===\n'
if git merge experiment; then exit 1; fi
printf '\n=== MARKERS GONE, RESULT STILL AMBIGUOUS ===\n'
printf 'Delivery: Monday\nDelivery: Tuesday\n' > cabbages.txt
cat cabbages.txt
git diff --check
test "$(grep -c '^Delivery:' cabbages.txt)" = 2
printf 'PASS: structural check does not choose the delivery policy\n'
printf '\n=== INTENDED RESULT, THEN STAGE ===\n'
printf 'Delivery: Tuesday (review approved)\n' > cabbages.txt
cat cabbages.txt
git diff --check
git add cabbages.txt
git status --short
git commit -qm 'Agree cabbage delivery'
printf '\n=== VERIFY COMPLETED MERGE ===\n'
cat cabbages.txt
git status --short
parent_count=$(git rev-list --parents -n 1 HEAD | awk '{print NF-1}')
printf 'Merge parents: %s\n' "$parent_count"
test "$parent_count" = 2
test -z "$(git status --porcelain)"
test "$(cat cabbages.txt)" = 'Delivery: Tuesday (review approved)'
if git grep -E '^(<<<<<<<|=======|>>>>>>>)' -- cabbages.txt; then exit 1; fi
printf 'PASS: intended result, no markers, two parents, clean worktree\n'
