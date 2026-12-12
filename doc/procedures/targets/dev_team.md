# Dev, Team

Deploys your branch to your own copy in dev. Each person's copy has their
first name in its prefix, e.g. **dev_jim_treasury**. Nobody else's copy
changes.

You **don't** need forks, but they're allowed. Everyone can share the repo
and make personal branches.

## Prerequisites

1. [setup.md](../setup.md): set up the laptop and CLI, with the **dev**
   profile.
2. A clone of the dataset's repo, in a folder on your laptop.
   - [start_repo.md](../start_repo.md) makes the repo.
   - Everyone else clones it: **git clone YOUR_REPO_URL**.
3. An admin gives you the dev grants: [grant_dev.md](grant_dev.md).
   - **CREATE CATALOG** on the metastore.
   - **CREATE MANAGED STORAGE** on the dev bucket's external location.

## Steps

1. Copy the team targets template and your own into **targets/**.
2. In the team file, uncomment **dev**. Change its **CHANGE_ME** lines:
   - The bucket.
   - The team's group.
   - The SQL warehouse's id, if the dataset has a **genie.yml**.
3. In **targets.me.local.yml**, put your first name in the prefix.
4. Optional: rename the team file to **targets.team.yml**, without
   **local**, so git tracks it. Share it with the team.
5. Make a branch for your change.
6. Check the plan. With no dataset yet, it says **Plan for dev: nothing**.
7. End.

```
cp doc/templates/target/targets.team.local.yml targets/
cp doc/templates/target/targets.me.local.yml targets/
edit targets/targets.team.local.yml
edit targets/targets.me.local.yml
# Optional: track the team file in git
mv targets/targets.team.local.yml targets/targets.team.yml
git switch -c YOUR_BRANCH
./tools/bundle_plan.ps1 -Target dev
```
