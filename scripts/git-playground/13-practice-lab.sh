#!/bin/bash
# Original capstone fixture. All repositories are temporary, with no network writes.
set -euo pipefail
export GIT_CONFIG_NOSYSTEM=1
export GIT_CONFIG_GLOBAL=/dev/null
export LC_ALL=C
TASK_LAB_DIR="$(mktemp -d -t kode-git-lab)"
if [[ "${1:-}" != --prepare ]]; then trap 'rm -rf "$TASK_LAB_DIR"' EXIT; fi
cd "$TASK_LAB_DIR"
git init --bare --initial-branch=main -q team.git
git init --initial-branch=main -q seed
git -C seed config user.name 'Barbara Gordon'
git -C seed config user.email 'barbara@example.invalid'
git -C seed config commit.gpgsign false
printf 'Timeout: 5s\nRetries: 0\n' > seed/settings.txt
git -C seed add settings.txt
git -C seed commit -qm 'Start computer settings'
git -C seed remote add origin ../team.git
git -C seed push -q origin main
git clone -q team.git bruce
git clone -q team.git barbara
for TASK_LAB_REPO in bruce barbara; do
  if [ "$TASK_LAB_REPO" = bruce ]; then
    git -C "$TASK_LAB_REPO" config user.name 'Bruce Wayne'
    git -C "$TASK_LAB_REPO" config user.email 'bruce@example.invalid'
  else
    git -C "$TASK_LAB_REPO" config user.name 'Barbara Gordon'
    git -C "$TASK_LAB_REPO" config user.email 'barbara@example.invalid'
  fi
  git -C "$TASK_LAB_REPO" config commit.gpgsign false
done
cd barbara
git switch -qc retry
printf 'Timeout: 8s\nRetries: 2\n' > settings.txt
git add settings.txt
git commit -qm 'Add retries and trial timeout'
TASK_FEATURE_COMMIT="$(git rev-parse HEAD)"
printf 'Batteries\n' > checklist.txt
printf 'START: Barbara on retry, before fetch\n'
cat settings.txt
git status --short --branch
cd ../bruce
printf 'Timeout: 10s\nRetries: 0\n' > settings.txt
git add settings.txt
git commit -qm 'Increase production timeout'
TASK_TEAM_COMMIT="$(git rev-parse HEAD)"
git push -q origin main
cd ../barbara
if [[ "${1:-}" == --prepare ]]; then
 printf 'Prepared practice folder: %s\n' "$TASK_LAB_DIR"
 printf 'Enter it with: cd %q\n' "$TASK_LAB_DIR/barbara"
 printf 'On retry; team main has an unfetched update and checklist.txt is untracked.\n'
 exit 0
fi
printf '\nCHECKPOINT 1: park unrelated untracked notes\n'
git status --short
git stash push -qu -m 'Park checklist'
test ! -e checklist.txt
git status --short --branch
git status --short
printf '\nCHECKPOINT 2: fetch then inspect, file unchanged\n'
git fetch -q origin
cat settings.txt
printf 'Fetched main:\n'
git show origin/main:settings.txt
printf '\nCHECKPOINT 3: merge on retry\n'
set +e
git merge --no-edit origin/main
TASK_MERGE_EXIT=$?
set -e
test "$TASK_MERGE_EXIT" -eq 1
git status --short
cat settings.txt
test "$(git branch --show-current)" = retry
printf '\nDECISION: keep team timeout 10s, retain feature retries 2\n'
printf 'Timeout: 10s\nRetries: 2\n' > settings.txt
git add settings.txt
git commit -qm 'Merge settings'
git merge-base --is-ancestor "$TASK_FEATURE_COMMIT" HEAD
git merge-base --is-ancestor "$TASK_TEAM_COMMIT" HEAD
test "$(git rev-list --parents -n 1 HEAD | awk '{print NF}')" -eq 3
printf '# Actual exercise assertions:\n# feature commit is an ancestor: yes\n# team commit is an ancestor: yes\n# merge parent count: 2\n'
cat settings.txt
printf '\nCHECKPOINT 4: share retry, not main\n'
git push -qu origin retry
test "$(git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}')" = 'origin/retry'
printf 'Shared retry:\n'
git --git-dir=../team.git show retry:settings.txt
printf 'Shared main:\n'
git --git-dir=../team.git show main:settings.txt
test "$(git --git-dir=../team.git show retry:settings.txt)" = "$(printf 'Timeout: 10s\nRetries: 2')"
test "$(git --git-dir=../team.git show main:settings.txt)" = "$(printf 'Timeout: 10s\nRetries: 0')"
printf '\nRESTORE: apply stash without deleting it\n'
git stash apply -q
cat checklist.txt
git stash list --format='%gs'
test "$(git stash list --format='%gs' | wc -l | tr -d ' ')" -eq 1
test "$(git status --porcelain)" = '?? checklist.txt'
printf '\nPASS: both commits retained; retry shared; main unchanged; checklist restored and stash retained.\n'
