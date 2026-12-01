#!/bin/sh
# Isolated local demonstration. No remotes, paid services, or existing repositories.
set -eu
scratch_dir=$(mktemp -d "${TMPDIR:-/tmp}/kode-branches.XXXXXX")
trap 'rm -rf "$scratch_dir"' EXIT HUP INT TERM
export GIT_CONFIG_NOSYSTEM=1
export GIT_CONFIG_GLOBAL=/dev/null
export GIT_AUTHOR_DATE='2026-11-30T00:00:00Z'
export GIT_COMMITTER_DATE='2026-11-30T00:00:00Z'
export LC_ALL=C
cd "$scratch_dir"
git init -q -b main
git config user.name 'Leia Example'
git config user.email 'leia@example.invalid'
printf 'Spaceship checklist\n' > ship.txt
git add ship.txt
git commit -qm 'Start Spaceship checklist'
printf 'Spaceship checklist\nFuel checked\n' > ship.txt
git add ship.txt
git commit -qm 'Check Spaceship fuel'
printf '\n=== BEFORE BRANCH ===\n'
git branch --show-current
git status --short
git log --format='%s' -2
printf '\n=== CREATE AND SWITCH ===\n'
git switch -c experiment
git config user.name 'Luke Example'
git config user.email 'luke@example.invalid'
git branch --show-current
git symbolic-ref --short HEAD
printf 'Engine ready\n' >> ship.txt
git add ship.txt
git commit -qm 'Check engine'
printf '\n=== FILE ON EXPERIMENT ===\n'
cat ship.txt
printf '\n=== FILE ON MAIN ===\n'
git switch main
cat ship.txt
printf '\n=== RETURN TO EXPERIMENT ===\n'
git switch experiment
cat ship.txt
printf '\n=== INDEPENDENT COMMIT ON MAIN ===\n'
git switch main
# Luke performs Leia's requested edit in this same folder.
printf 'Spaceship checklist\nFuel checked\nShields ready\n' > ship.txt
git add ship.txt
git commit -qm 'Shields ready'
printf '\n=== MAIN FILE AT D ===\n'
cat ship.txt
git log --all --graph --format='%s'
printf '\n=== RETURN TO EXPERIMENT BEFORE PREDICTION ===\n'
git switch experiment
git branch --show-current
printf '\n=== BRANCH DOES NOT SWITCH ===\n'
git branch spare
git branch --show-current
printf '\n=== ASSERTIONS ===\n'
test "$(git symbolic-ref --short HEAD)" = experiment
test "$(git show experiment:ship.txt | tail -1)" = 'Engine ready'
test "$(git show main:ship.txt | tail -1)" = 'Shields ready'
test "$(git rev-list --count main)" = 3
test "$(git rev-list --count experiment)" = 3
test -z "$(git status --porcelain)"
printf 'PASS: independent branches, HEAD and restored files\n'
