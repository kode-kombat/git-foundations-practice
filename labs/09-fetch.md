# 09 — Fetch succeeded. Why did my file stay unchanged?

This is a fresh, disposable example. It does not reuse lesson08 files. Git must be installed. All files contain illustrative case-note text; Holmes and Watson are example teammates, not real case investigators.

From the root of this public practice checkout, run:

```sh
bash scripts/git-playground/09-remotes.sh --prepare
```

Copy and run the exact `cd` command printed by preparation. It enters a new temporary parent folder containing `case.git`, `holmes`, and `watson`. `case.git` is a bare repository: shared recorded history with no ordinary working files. Both clones already exist and start from the commit containing `case-notes.txt` with one line, `Case opened.`. Preparation configured each clone's identity and its own `origin` location. Do not run the displayed clone replay into these existing folders.

1. In the terminal, `cd watson`, then `git remote`: output is `origin`.
2. Enter Holmes's clone: `cd ../holmes`. In your editor open this folder's `case-notes.txt` and append a second line exactly `Inspect the footprints.`. Save the file. Then use the terminal:

```sh
git add case-notes.txt
git commit -m 'Record footprints'
git push origin main
```

3. Enter Watson's clone and learn about the pushed commit:

```sh
cd ../watson
git fetch origin
cat case-notes.txt
git show origin/main:case-notes.txt
git status --short --branch
```

`cat` prints one line; `git show` prints two. Watson's `main` still selects the original snapshot; Watson's local `origin/main` selects the fetched snapshot. `reference:path` means read a file path from the recorded version selected by that reference. Status says behind1, comparing these two local names. Neither command edits the shared repository.

4. With no unfinished edits or independent local commits, integrate:

```sh
git pull --ff-only origin main
cat case-notes.txt
```

The working file now has two lines. `--ff-only` refuses separate diverging commits rather than selecting a merge strategy.

5. In Watson's editor append a third line exactly `Check the witness report.` and save. Record it locally, then read the separate shared snapshot:

```sh
git add case-notes.txt
git commit -m 'Check witness report'
git status --short --branch
git --git-dir=../case.git show main:case-notes.txt
```

Status says ahead1; shared history still records two lines. The `--git-dir` inspection reads the separate bare repository, not Watson's working file.

6. Publish to the local shared repository and inspect it:

```sh
git push origin main
git --git-dir=../case.git show main:case-notes.txt
```

Shared history now records all three lines. Watson's successful push also refreshes his local `origin/main`. Holmes's clone still needs a fetch/integration to update its own copy.

For a complete automatic reproduction with assertions and automatic cleanup instead of hands-on entry, run the fixture without `--prepare` from the Tutorial Studio project root. Prepared hands-on folders are retained for practice; they are outside the project and no network host is contacted.
