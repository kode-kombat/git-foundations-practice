#!/bin/bash
# No network writes: a temporary bare repository stands in for the shared host.
set -euo pipefail
export GIT_CONFIG_NOSYSTEM=1
export GIT_CONFIG_GLOBAL=/dev/null
export LC_ALL=C
TASK_DEMO_DIR="$(mktemp -d -t kode-remotes)"
if [[ "${1:-}" != "--prepare" ]]; then
 trap 'rm -rf "$TASK_DEMO_DIR"' EXIT
fi
cd "$TASK_DEMO_DIR"
git init --bare --initial-branch=main -q case.git
git init --initial-branch=main -q seed
cd seed
git config user.name 'Holmes'
git config user.email 'teammate@example.invalid'
git config commit.gpgsign false
printf 'Case opened.\n' > case-notes.txt
git add case-notes.txt
git commit -qm 'Open case'
git remote add origin ../case.git
git push -q origin main
cd ..
git clone -q case.git holmes
git clone -q case.git watson
for TASK_REPO in holmes watson; do
 git -C "$TASK_REPO" config user.name 'Example Teammate'
 git -C "$TASK_REPO" config user.email 'teammate@example.invalid'
 git -C "$TASK_REPO" config commit.gpgsign false
done
git -C holmes config user.name Holmes
git -C watson config user.name Watson
if [[ "${1:-}" == "--prepare" ]]; then
 printf 'Prepared practice folder: %s\n' "$TASK_DEMO_DIR"
 printf 'Enter it with: cd %q\n' "$TASK_DEMO_DIR"
 printf 'The prepared repositories are retained for your practice.\n'
 exit 0
fi
cd holmes
printf 'Inspect the footprints.\n' >> case-notes.txt
git add case-notes.txt
git commit -qm 'Record footprints'
git push -q origin main
cd ../watson
printf '$ git remote\n'
git remote
printf '\nBefore fetch: case-notes.txt\n'
cat case-notes.txt
TASK_MAIN_BEFORE="$(git rev-parse main)"
TASK_FILE_BEFORE="$(cat case-notes.txt)"
printf '\n$ git fetch origin\n'
git fetch -q origin
test "$(git rev-parse main)" = "$TASK_MAIN_BEFORE"
test "$(cat case-notes.txt)" = "$TASK_FILE_BEFORE"
test "$(git rev-parse main)" != "$(git rev-parse origin/main)"
printf '$ cat case-notes.txt\n'
cat case-notes.txt
printf '\n$ git show origin/main:case-notes.txt\n'
git show origin/main:case-notes.txt
printf '\n$ git status --short --branch\n'
git status --short --branch
printf '\n$ git pull --ff-only origin main\n'
git pull -q --ff-only origin main
printf '$ cat case-notes.txt\n'
cat case-notes.txt
printf '\nEdit, stage, commit locally\n'
printf 'Check the witness report.\n' >> case-notes.txt
git add case-notes.txt
git commit -qm 'Check witness report'
printf '$ git status --short --branch\n'
git status --short --branch
printf '\n$ git --git-dir=../case.git show main:case-notes.txt\n'
git --git-dir=../case.git show main:case-notes.txt
printf '\n$ git push origin main\n'
git push -q origin main
printf '\n$ git --git-dir=../case.git show main:case-notes.txt\n'
git --git-dir=../case.git show main:case-notes.txt
printf '\n$ git status --short --branch\n'
git status --short --branch

test "$(git rev-parse main)" = "$(git rev-parse origin/main)"
test "$(git rev-parse main)" = "$(git --git-dir=../case.git rev-parse main)"
printf "\nPASS: fetch preserved file/main; push updated origin/main.\n"
