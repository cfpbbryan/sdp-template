← none | [lead.md](lead.md) →

# Make a Change

A developer's everyday loop: branch, test in your dev, then share the
change so it reaches master.

## Prerequisites

1. [dev_team.md](../targets/dev_team.md): your dev target is set up.

## A. Branch

1. Switch to master, and pull.
2. Make a branch, **YOUR_BRANCH**, e.g. **jim/add-fred**.

## B. Test in Dev

1. Make the change, e.g. with [add_table.md](../build_dataset/add_table.md).
2. Check the plan, deploy to your dev, and check the plan again.
3. Test it in dev. Check: the change works.
4. Commit the change.

## C. Share

1. Push your branch. Where it goes depends on how you cloned:
   - A fork of the repo: push to your fork, then open a 
     PR into the repo's master. The lead merges it.
   - A clone of the repo: push the branch there. The lead merges it,
     or you do, if your team lets developers merge.
2. Check: the change is in the repo's master.
3. Switch to master, and pull.
4. Delete your branch.
5. End.

```
git switch master
git pull
git switch -c YOUR_BRANCH

# Make your changes here, e.g. with add_table.md

./tools/bundle_plan.ps1 -Target dev
databricks bundle deploy -t dev
./tools/bundle_plan.ps1 -Target dev
git add -A
git commit -m "YOUR_MESSAGE"
git push -u origin YOUR_BRANCH

# Now someone has to merge your branch into master: the lead, or you

git switch master
git pull
git branch -d YOUR_BRANCH
```

---

← none | [lead.md](lead.md) →
