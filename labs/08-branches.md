# 08 — Switching branches selects a recorded version

Run `bash prepare.sh 08`, then the printed `cd` command. The prepared preview is a clean practice repository on `experiment`.

- `main` records `ship.txt` with two lines: `Spaceship checklist` and `Fuel checked`.
- `experiment` starts from that history and adds a commit with a third line, `Engine ready`.
- Both commits are safe in this same local repository. No file was lost.

**Terminal:** inspect the current branch and file:

```sh
git branch --show-current
cat ship.txt
git log --all --graph --oneline
```

Predict the saved file contents after `git switch main`. Run it and then `cat ship.txt`. Return with `git switch experiment` and inspect again.

<details><summary>Explain the result</summary>

The third line disappears on `main` and returns on `experiment`. Switching a branch changes which recorded version is selected and restores that version’s tracked file. It does not delete the other branch’s commit. `HEAD` identifies your current position; in this exercise it refers to the selected branch.

</details>

## Give the branches different changes

Switch to `main`. **In your editor**, append `Shields ready` to its two-line `ship.txt`, then save. **In the terminal:**

```sh
git add ship.txt
git commit -m "Shields ready"
git log --all --graph --oneline
git switch experiment
cat ship.txt
```

The branches now select different third lines. Predict what `git branch spare` does before running it. Check `git branch --show-current` afterward. Creating a branch name alone does not switch to it; `git switch -c NAME` combines creation and switching. Perform all experiments in this fresh practice folder, with clean saved work before switching.
