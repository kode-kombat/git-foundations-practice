# Rejected push

Tony and Shuri start with separate local clones and a local bare shared repository. Publish Tony’s lights change first; a later Shuri push without integrating it is rejected.

Requires Git and Bash. From the root of this public companion checkout:

```sh
bash scripts/git-playground/11-rejected-push.sh --prepare
```

Follow the printed `cd` instruction. The script creates a fresh local temporary exercise and leaves it available. It does not change your projects or contact a remote service. For11/13, `origin` is a local bare repository, not GitHub.

Start by running:

```sh
cd tony
```

Predict what will change and explain why before continuing. Inspect the branch, file contents and status after each step.

<details>
<summary>Solution direction</summary>

Append `Add lights.` to `suit-blueprint.txt`, add and commit it, then `git push origin main`. In `../shuri`, create `shield-test.txt` containing `Shield test passed.`, add and commit it, then try the push. Use `git fetch origin`, inspect the histories, merge `origin/main`, verify both changes and push. Do not force-push over the teammate.

For the complete executed demonstration and assertions, run this from the companion checkout:

```sh
bash scripts/git-playground/11-rejected-push.sh
```

The default demonstration cleans up only the temporary directory it creates. The `--prepare` folder remains for practice; delete only that printed exercise directory when finished.

</details>
