#!/bin/bash
# Reproduce a normal rejected update using owned temporary local repositories.
set -euo pipefail
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null LC_ALL=C GIT_TERMINAL_PROMPT=0
TASK_DEMO_DIR="$(mktemp -d -t kode-rejected-push)"
if [[ "${1:-}" != "--prepare" ]]; then
 trap 'rm -rf "$TASK_DEMO_DIR"' EXIT
fi
cd "$TASK_DEMO_DIR"
git init --bare --initial-branch=main -q lab.git
git init --initial-branch=main -q seed
git -C seed config user.name Tony
git -C seed config user.email teammate@example.invalid
git -C seed config commit.gpgsign false
printf 'Suit frame ready.\n' > seed/suit-blueprint.txt
git -C seed add suit-blueprint.txt
git -C seed commit -qm 'Start suit plan'
git -C seed remote add origin ../lab.git
git -C seed push -q origin main
for TASK_REPO in tony shuri; do
 git clone -q lab.git "$TASK_REPO"
 git -C "$TASK_REPO" config user.name 'Example Teammate'
 git -C "$TASK_REPO" config user.email teammate@example.invalid
 git -C "$TASK_REPO" config commit.gpgsign false
done
git -C tony config user.name Tony
git -C shuri config user.name Shuri
if [[ "${1:-}" == "--prepare" ]]; then
 printf 'Prepared practice folder: %s\n' "$TASK_DEMO_DIR"
 printf 'Enter it with: cd %q\n' "$TASK_DEMO_DIR"
 printf 'The prepared repositories are retained for your practice.\n'
 exit 0
fi
printf 'Add lights.\n' >> tony/suit-blueprint.txt
git -C tony add suit-blueprint.txt
git -C tony commit -qm 'Tony lights'
git -C tony push -q origin main
TASK_TONY_TIP="$(git -C tony rev-parse main)"
printf 'Shield test passed.\n' > shuri/shield-test.txt
git -C shuri add shield-test.txt
git -C shuri commit -qm 'Shuri shield test'
cd shuri
TASK_SHURI_TIP="$(git rev-parse main)"
TASK_REMOTE_BEFORE="$(git --git-dir=../lab.git rev-parse main)"
printf '$ git push origin main\n'
if git push origin main > "$TASK_DEMO_DIR/push.out" 2> "$TASK_DEMO_DIR/push.err"; then
 echo 'Expected a non-fast-forward rejection' >&2; exit 1
fi
sed -n '/\[rejected\]/p' "$TASK_DEMO_DIR/push.err"
test "$(git rev-parse main)" = "$TASK_SHURI_TIP"
test "$(git --git-dir=../lab.git rev-parse main)" = "$TASK_REMOTE_BEFORE"
printf '\nShuri local file after rejection\n'
cat shield-test.txt
printf '\nShared file after rejection\n'
git --git-dir=../lab.git show main:suit-blueprint.txt
printf '\n$ git status --short --branch\n'
git status --short --branch
printf '\n$ git fetch origin\n'
git fetch -q origin
printf '$ git status --short --branch\n'
git status --short --branch
printf '\n$ git log --format=%%s main..origin/main\n'
git log --format=%s main..origin/main
printf '\n$ git log --format=%%s origin/main..main\n'
git log --format=%s origin/main..main
printf '\n$ git merge origin/main -m "Combine suit and shield"\n'
git merge -q origin/main -m 'Combine suit and shield'
test "$(git rev-list --parents -n 1 main | awk '{print NF}')" = 3
git merge-base --is-ancestor "$TASK_TONY_TIP" main
git merge-base --is-ancestor "$TASK_SHURI_TIP" main
printf '$ cat suit-blueprint.txt\n'
cat suit-blueprint.txt
printf '$ cat shield-test.txt\n'
cat shield-test.txt
printf '\n$ git log -1 --format=%%s\n'
git log -1 --format=%s
printf '\n$ git push origin main\n'
git push -q origin main
printf '\nShared files after successful push\n'
git --git-dir=../lab.git show main:suit-blueprint.txt
git --git-dir=../lab.git show main:shield-test.txt
test "$(git --git-dir=../lab.git rev-parse main)" = "$(git rev-parse main)"
printf '\n$ git status --short --branch\n'
git status --short --branch
printf '\nPASS: rejection preserved both tips; merge retains both commits.\n'
