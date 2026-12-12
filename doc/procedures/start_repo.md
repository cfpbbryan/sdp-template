# Start Repo

Make your own repo from this one. Each repo holds one dataset.

This repo stays **upstream**, where your fixes come from:
[upstream.md](upstream.md).

## Prerequisites

1. [setup.md](setup.md): set up the laptop and CLI.
2. An empty GitHub repo, with no README, named **YOUR_REPO**.

## Steps

1. Clone this repo into a folder named **YOUR_REPO**.
2. Rename the remote to **upstream**.
3. Disable pushing to **upstream**.
4. Add your repo as **origin** (this would be your repo on github).
5. In **databricks.yml**, change **YOUR_BUNDLE** to the dataset's name, e.g.
   **treasury**.
   > **Warning:** don't change it after the first deploy. A new name means a
   > destroy and a redeploy.
6. Commit and push to **origin**.
7. End.

```
git clone YOUR_UPSTREAM_URL YOUR_REPO
cd YOUR_REPO
git remote rename origin upstream
git remote set-url --push upstream DISABLED
git remote add origin YOUR_REPO_URL
edit databricks.yml
git add -A
git commit -m "Start YOUR_REPO"
git push -u origin master
```

Next, everyone else clones your repo: [targets/dev_team.md](targets/dev_team.md).
