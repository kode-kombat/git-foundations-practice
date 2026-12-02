# Tutorial Studio — Git Practice

The public, runnable companion to Kode Kombat’s Git foundations pilot. Only Git and Bash are required. These are original teaching exercises; fictional names label example people and require no story knowledge.

```sh
git clone https://github.com/kode-kombat/git-foundations-practice.git
cd git-foundations-practice
```

Stay in this checkout when running a preparation command. In the fetch video, “Tutorial Studio project folder” means this public companion project’s root; you do not need the private video-production application. The script path shown in that video is included here exactly.

| Video / lab | Practice | Prepare a fresh local exercise |
|---|---|---|
| 07: I saved the file. Why didn’t Git commit it? | [Prepared versus saved file](labs/07-staging.md) | `bash prepare.sh 07` |
| 08: Why did my code disappear when I switched Git branches? | [Two branches, two versions](labs/08-branches.md) | `bash prepare.sh 08` |
| 09: Git fetch worked. Why didn’t my files change? | [Fetch versus integration](labs/09-fetch.md) | `bash scripts/git-playground/09-remotes.sh --prepare` |

Each preparation command creates a new temporary folder, configures identities only inside its practice repositories, prints the exact `cd` command and leaves that folder available. It does not modify your projects or global Git configuration, contact GitHub, require credentials, or push anything online. You can delete the printed practice folder manually when finished. Do not run the lesson’s displayed commands inside an unrelated repository.

Use your editor for file contents and your terminal for commands. The exercises explain which is which. Read each prediction before opening its solution.

## Verify the demonstrated results

These complete solutions run in disposable folders, check the outcomes, and clean up only the temporary folders they created:

```sh
bash scripts/git-playground/07-first-commit.sh
bash scripts/git-playground/08-branches-head.sh
bash scripts/git-playground/09-remotes.sh
```

The fetch lab uses a local bare repository in place of a hosted service, so there is no network push or paid account. Run a preparation command again for a fresh attempt; it always creates a new folder.

Videos: [Kode Kombat](https://www.youtube.com/channel/UClDyds7ubexZBdHkPNEJ_4w). MIT-licensed code. This repository contains practice material, not the private production studio, credentials or generated narration.

## Pilot video release schedule

One video per day at 09:00 Toronto time (UTC−05:00), December 2–4, 2026. These links become public at the scheduled times. The exercises above are available now.

| Date | Video |
|---|---|
| December 2 | [I Saved the File. Why Didn’t Git Commit It?](https://youtu.be/9ljKbfuJPsc) |
| December 3 | [Why Did My Code Disappear When I Switched Git Branches?](https://youtu.be/sjf7YT4R72g) |
| December 4 | [Git Fetch Worked. Why Didn’t My Files Change?](https://youtu.be/Uy5UcgNUWUU) |

[Complete Git playlist](https://www.youtube.com/playlist?list=PLGwddMsube4s).
