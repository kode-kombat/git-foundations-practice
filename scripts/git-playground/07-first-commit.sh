#!/usr/bin/env bash
# Fully local, disposable demonstration. Does not alter the caller's repository.
set -euo pipefail
git_demo_dir="$(mktemp -d "${TMPDIR:-/tmp}/kode-first-commit.XXXXXX")"
trap 'rm -rf "$git_demo_dir"' EXIT
cd "$git_demo_dir"
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export GIT_AUTHOR_DATE='2026-11-30T00:00:00-05:00' GIT_COMMITTER_DATE='2026-11-30T00:00:00-05:00'
git init -q -b main
git config user.name 'Hermione'
git config user.email 'hermione@example.invalid'
printf 'Milk\n' > shopping.txt
printf '%s\n' '$ git status --short'
git status --short
git add shopping.txt
printf '%s\n' '$ git status --short'
git status --short
printf 'Milk and bread\n' > shopping.txt
printf '%s\n' '$ git status --short'
git status --short
printf '%s\n' '$ git show :shopping.txt'
git show :shopping.txt
printf '%s\n' '$ cat shopping.txt'
cat shopping.txt
printf '%s\n' '$ git diff --cached -- shopping.txt'
git diff --cached -- shopping.txt
printf '%s\n' '$ git diff -- shopping.txt'
git diff -- shopping.txt
printf '%s\n' '$ git commit -m "Record shopping list"'
git commit -q -m 'Record shopping list'
printf '%s\n' '$ git show HEAD:shopping.txt'
git show HEAD:shopping.txt
printf '%s\n' '$ cat shopping.txt'
cat shopping.txt
printf '%s\n' '$ git log -1 --format=%s'
git log -1 --format=%s
printf '%s\n' '$ git status --short'
git status --short
# Assertions intentionally not shown as introductory commands.
test "$(git show HEAD:shopping.txt)" = 'Milk'
test "$(cat shopping.txt)" = 'Milk and bread'
test "$(git status --short)" = ' M shopping.txt'
printf '%s\n' '$ git add shopping.txt' '$ git diff --cached -- shopping.txt'
git add shopping.txt
git diff --cached -- shopping.txt
printf '%s\n' '$ git commit -m "Add bread"'
git commit -q -m 'Add bread'
printf '%s\n' '$ git show HEAD:shopping.txt'
git show HEAD:shopping.txt
test "$(git show HEAD:shopping.txt)" = 'Milk and bread'
printf '%s\n' '$ git log --format=%s'
git log --format=%s
printf '%s\n' '$ git status --short'
git status --short
test -z "$(git status --short)"
printf '%s\n' 'VERIFIED: commits preserve the staged snapshot; later edits remain outside it.'
