# Merge conflict resolution

Aang and Toph changed the same delivery line. A resolved file must express one agreed plan, not merely lack markers.

Requires Git and Bash. From the root of this public companion checkout:

```sh
bash scripts/git-playground/10-merge-conflicts.sh --prepare
```

Follow the printed `cd` instruction. The script creates a fresh local temporary exercise and leaves it available. It does not change your projects or contact a remote service. For11/13, `origin` is a local bare repository, not GitHub.

Start by running:

```sh
git merge experiment
```

Predict what will change and explain why before continuing. Inspect the branch, file contents and status after each step.

<details>
<summary>Solution direction</summary>

Write exactly `Delivery: Tuesday (review approved)`, check the file, run `git diff --check`, then `git add cabbages.txt` and `git commit`. A merge does not decide the delivery policy for you. Before resolving, `git merge --abort` can return this clean starting case to its pre-merge state.

For the complete executed demonstration and assertions, run this from the companion checkout:

```sh
bash scripts/git-playground/10-merge-conflicts.sh
```

The default demonstration cleans up only the temporary directory it creates. The `--prepare` folder remains for practice; delete only that printed exercise directory when finished.

</details>
