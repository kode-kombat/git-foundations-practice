# Teamwork practice lab

Barbara’s retry branch changes timeout and retries. Bruce has updated the shared main timeout. Preserve both contributions and keep the unrelated checklist out of the commit.

Requires Git and Bash. From the root of this public companion checkout:

```sh
bash scripts/git-playground/13-practice-lab.sh --prepare
```

Follow the printed `cd` instruction. The script creates a fresh local temporary exercise and leaves it available. It does not change your projects or contact a remote service. For11/13, `origin` is a local bare repository, not GitHub.

Start by running:

```sh
git status --short --branch
```

Predict what will change and explain why before continuing. Inspect the branch, file contents and status after each step.

<details>
<summary>Solution direction</summary>

Park the untracked checklist with `git stash push -u`. Fetch and inspect `origin/main`, then merge it while on `retry`. Resolve `settings.txt` to `Timeout: 10s` and `Retries: 2` on separate lines. Add and commit the resolution, verify both histories are ancestors, and push `retry` with `git push -u origin retry`. Shared main must remain unchanged. Finally `git stash apply` restores the checklist while retaining the stash entry.

For the complete executed demonstration and assertions, run this from the companion checkout:

```sh
bash scripts/git-playground/13-practice-lab.sh
```

The default demonstration cleans up only the temporary directory it creates. The `--prepare` folder remains for practice; delete only that printed exercise directory when finished.

</details>
