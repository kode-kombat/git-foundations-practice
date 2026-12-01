#!/usr/bin/env bash
set -euo pipefail
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
case "${1:-}" in
  09) bash "$(dirname "$0")/scripts/git-playground/09-remotes.sh" --prepare; exit ;;
  07|08) ;;
  *) printf 'Usage: bash prepare.sh 07|08|09\n' >&2; exit 2 ;;
esac
PRACTICE_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/kode-practice.XXXXXX")"
git init -q -b main "$PRACTICE_ROOT"
cd "$PRACTICE_ROOT"
if [[ "$1" == 07 ]]; then
 git config user.name Hermione
 git config user.email hermione@example.invalid
else
 git config user.name 'Leia Example'
 git config user.email leia@example.invalid
 printf 'Spaceship checklist\n' > ship.txt
 git add ship.txt
 git commit -qm 'Start Spaceship checklist'
 printf 'Fuel checked\n' >> ship.txt
 git add ship.txt
 git commit -qm 'Check Spaceship fuel'
 git switch -qc experiment
 git config user.name 'Luke Example'
 git config user.email luke@example.invalid
 printf 'Engine ready\n' >> ship.txt
 git add ship.txt
 git commit -qm 'Check engine'
fi
printf 'Prepared practice folder: %s\n' "$PRACTICE_ROOT"
printf 'Enter it with: cd %q\n' "$PRACTICE_ROOT"
printf 'This folder is retained for your practice.\n'
