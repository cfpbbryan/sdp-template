# Start a Repo

Makes your own repo from this one, for one dataset. Everyone else then
clones it and works on branches: [targets/dev_team.md](targets/dev_team.md).

The docs support one dataset per repo.

This repo is upstream. Your repo rebases onto it to get fixes:
[upstream.md](upstream.md).

## Prerequisites

1. [setup.md](setup.md): set up the computer and the CLI.
2. An empty repo on GitHub, with no README, named **YOUR_REPO**, e.g.
   **treasury-pipelines**.

## Steps

1. Clone this repo into a folder named **YOUR_REPO**, e.g.
   **treasury-pipelines**.
2. Rename the remote to **upstream**, disable pushing to it, and add your
   repo as **origin**.
3. In **databricks.yml**, change the bundle's name, **YOUR_BUNDLE**, to the
   dataset's name, e.g. **treasury**. The bundle name comes from this
   line, not from the repo name. It names the bundle's state folder. Don't
   change it after the first deploy: a new name means a destroy and a
   redeploy.
4. Optional: copy the example you want into **datasets/**. Or add your own
   later with [build_dataset.md](build_dataset.md).
5. Commit, and push to origin.
6. End.

```
git clone YOUR_UPSTREAM_URL YOUR_REPO
cd YOUR_REPO
git remote rename origin upstream
git remote set-url --push upstream DISABLED
git remote add origin YOUR_REPO_URL
edit databricks.yml
# Optional: copy one example
cp -r examples/YOUR_DATASET datasets/
git add -A
git commit -m "Start YOUR_REPO"
git push -u origin master
```
