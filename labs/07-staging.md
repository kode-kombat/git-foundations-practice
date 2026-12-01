# 07 — Saving and preparing are separate choices

Run `bash prepare.sh 07` from the public checkout. Run the exact `cd` command it prints. You are now inside a fresh practice repository with a configured example identity and no files.

1. **Editor:** create `shopping.txt` containing one line, `Milk`. Save it.
2. **Terminal:** run `git add shopping.txt` to prepare this version.
3. **Editor:** replace the line with `Milk and bread`. Save it. Do not add again yet.
4. Predict: which line will the next commit record?
5. **Terminal:** inspect the prepared and saved versions:

```sh
git show :shopping.txt
cat shopping.txt
git diff --cached -- shopping.txt
git diff -- shopping.txt
```

Record a checkpoint and inspect it:

```sh
git commit -m "Record shopping list"
git show HEAD:shopping.txt
cat shopping.txt
git status --short
```

<details><summary>Expected result and why</summary>

The commit contains `Milk`. The saved working file contains `Milk and bread`. `git add` prepared a copy before your second edit. A commit records prepared contents, not every later editor save. The comparison signs in `git diff` are display marks, not characters in the file.

</details>

Now include the saved edit deliberately. Run `git add shopping.txt`, inspect `git diff --cached -- shopping.txt`, then `git commit -m "Add bread"`. Check `git show HEAD:shopping.txt` and `git status --short`. The recorded file should now contain `Milk and bread`, and status should be clean.

Transfer question: if you save another change after adding, how can you ensure that later change enters the next commit? Explain your choice before testing it in this disposable folder.
