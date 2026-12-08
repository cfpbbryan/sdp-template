# Dev, Team

Deploys your branch to your own copy in dev. Everyone on the team has a
copy, kept apart by the first name in their prefix, e.g.
**dev_jim_treasury**. Nobody else's copy changes.

You **don't** need forks, but they're allowed. Everyone can share the repo
and make personal branches.

## Prerequisites

1. [setup.md](../setup.md): set up the computer and the CLI, with the
   **dev** profile.
2. A clone of the dataset's repo, in a folder on your computer.
   [start_repo.md](../start_repo.md) makes the repo, once per dataset.
   Everyone else clones it: **git clone YOUR_REPO_URL**.
3. An admin gives you **CREATE CATALOG** on the metastore, and
   **CREATE MANAGED STORAGE** on the dev bucket's external location, see
   [grant_dev.md](grant_dev.md).

## Steps

1. Copy the team targets template and your own into **targets/**, unless
   you have them.
2. In the team file, uncomment **dev**. Change its
   **CHANGE_ME** lines: the bucket, the team's group, and the SQL
   warehouse's id if the dataset has a **genie.yml**.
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
