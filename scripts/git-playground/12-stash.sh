#!/usr/bin/env bash
# Local disposable repo; no caller files, configuration or remotes changed.
set -euo pipefail
stash_demo_dir="$(mktemp -d "${TMPDIR:-/tmp}/kode-stash.XXXXXX")"
if [[ "${1:-}" != --prepare ]]; then trap 'rm -rf "$stash_demo_dir"' EXIT; fi
cd "$stash_demo_dir"
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export GIT_AUTHOR_DATE='2026-11-30T00:00:00-05:00' GIT_COMMITTER_DATE='2026-11-30T00:00:00-05:00'
git init -q -b main
git config user.name 'Frodo'
git config user.email 'frodo@example.invalid'
printf 'Bread\n' > shopping.txt
git add shopping.txt
git commit -q -m 'Record shopping list'
test "$(git log -1 --format=%an main)" = 'Frodo'
git switch -q -c frodo
git config user.name 'Frodo'
git config user.email 'frodo@example.invalid'
printf 'Bread and water\n' > shopping.txt
printf 'Ring\n' > ring.txt
if [[ "${1:-}" == --prepare ]]; then
 printf 'Prepared practice folder: %s\n' "$stash_demo_dir"
 printf 'Enter it with: cd %q\n' "$stash_demo_dir"
 printf 'On frodo; shopping.txt has an unstaged edit and ring.txt is untracked.\n'
 exit 0
fi
printf '%s\n' '$ git status --short'
git status --short
printf '%s\n' '$ git stash push -m "shopping draft"'
git stash push -q -m 'shopping draft'
printf '%s\n' '$ cat shopping.txt'
cat shopping.txt
printf '%s\n' '$ cat ring.txt'
cat ring.txt
printf '%s\n' '$ git status --short'
git status --short
test "$(cat shopping.txt)" = 'Bread'
test "$(cat ring.txt)" = 'Ring'
printf '%s\n' '$ git stash apply'
git stash apply -q
printf '%s\n' '$ cat shopping.txt'
cat shopping.txt
printf '%s\n' '$ git stash list --format=%s'
git stash list --format=%s
test "$(git stash list --format=%s)" = 'On frodo: shopping draft'
test "$(cat shopping.txt)" = 'Bread and water'
printf '%s\n' '$ git add shopping.txt' '$ git commit -m "Finish shopping list"'
git add shopping.txt
git commit -q -m 'Finish shopping list'
printf '%s\n' '$ git show HEAD:shopping.txt'
git show HEAD:shopping.txt
test "$(git show HEAD:shopping.txt)" = 'Bread and water'
test "$(git show main:shopping.txt)" = 'Bread'
printf '%s\n' '$ git stash drop'
git stash drop -q
printf '%s\n' '$ git stash list --format=%s'
git stash list --format=%s
test -z "$(git stash list)"
printf 'Bread and rope\n' > shopping.txt
printf '%s\n' '$ git stash push -u -m "shopping and ring"'
git stash push -q -u -m 'shopping and ring'
printf '%s\n' '$ cat shopping.txt'
cat shopping.txt
printf '%s\n' '$ test -e ring.txt; echo $?'
if test -e ring.txt; then printf '0\n'; else printf '1\n'; fi
printf '%s\n' '$ git status --short'
git status --short
test ! -e ring.txt
test -z "$(git status --short)"
printf '%s\n' '$ git switch main'
git switch -q main
printf '%s\n' '$ cat shopping.txt'
cat shopping.txt
printf '%s\n' '$ git switch frodo'
git switch -q frodo
printf '%s\n' '$ cat shopping.txt'
cat shopping.txt
test "$(cat shopping.txt)" = 'Bread and water'
test ! -e ring.txt
test -n "$(git stash list)"
printf '%s\n' '$ git stash pop'
git stash pop -q
printf '%s\n' '$ cat shopping.txt'
cat shopping.txt
printf '%s\n' '$ cat ring.txt'
cat ring.txt
printf '%s\n' '$ git stash list --format=%s'
git stash list --format=%s
printf '%s\n' '$ git status --short'
git status --short
test "$(cat shopping.txt)" = 'Bread and rope'
test "$(cat ring.txt)" = 'Ring'
test -z "$(git stash list)"
printf '%s\n' 'VERIFIED: default stash leaves untracked files; apply retains entry; -u includes untracked; successful pop removes entry.'

# Independent boundary checks inside this script's disposable directory.
mkdir boundaries
cd boundaries
git init -q -b main
git config user.name 'Frodo'
git config user.email 'frodo@example.invalid'
printf 'base\n' > shopping.txt
printf '*.log\n' > .gitignore
git add shopping.txt .gitignore
git commit -q -m 'Boundary base'
printf 'staged draft\n' > shopping.txt
git add shopping.txt
printf 'ignored content\n' > debug.log
printf 'untracked content\n' > ring.txt
git stash push -q -u -m 'scope check'
test -f debug.log
test ! -e ring.txt
git stash apply -q
test "$(git status --short shopping.txt)" = ' M shopping.txt'
printf '%s\n' 'BOUNDARY VERIFIED: -u leaves ignored debug.log; ordinary apply did not restore original staging.'
git add shopping.txt ring.txt
git commit -q -m 'Keep restored boundary work'
git stash drop -q
printf 'stashed conflict\n' > shopping.txt
git stash push -q -m 'conflicting edit'
printf 'different committed line\n' > shopping.txt
git add shopping.txt
git commit -q -m 'Conflicting task change'
if git stash pop > conflict-output.txt 2>&1; then
 printf '%s\n' 'ERROR: expected conflict' >&2; exit 1
fi
test -n "$(git stash list)"
test "$(git status --short shopping.txt)" = 'UU shopping.txt'
printf '%s\n' 'BOUNDARY VERIFIED: conflicted pop keeps the stash entry and leaves an unresolved file.'
