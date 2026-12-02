# Stash and untracked files

Frodo has a tracked shopping list edit and a new untracked ring.txt file. The ring is an ordinary object in this example.

Requires Git and Bash. From the root of this public companion checkout:

```sh
bash scripts/git-playground/12-stash.sh --prepare
```

Follow the printed `cd` instruction. The script creates a fresh local temporary exercise and leaves it available. It does not change your projects or contact a remote service. For11/13, `origin` is a local bare repository, not GitHub.

Start by running:

```sh
git status --short
```

Predict what will change and explain why before continuing. Inspect the branch, file contents and status after each step.

<details>
<summary>Solution direction</summary>

Run `git stash push -m "shopping draft"`, then inspect `shopping.txt` and `ring.txt`. Default stash parks tracked changes, not the untracked file. Apply the stash to restore the shopping edit, then use `git stash push -u -m "include new file"` to include both. `apply` retains the stash entry; check the result before deciding to drop it.

For the complete executed demonstration and assertions, run this from the companion checkout:

```sh
bash scripts/git-playground/12-stash.sh
```

The default demonstration cleans up only the temporary directory it creates. The `--prepare` folder remains for practice; delete only that printed exercise directory when finished.

</details>
