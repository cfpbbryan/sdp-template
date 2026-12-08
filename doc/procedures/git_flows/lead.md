← [developer.md](developer.md) | [first_release.md](first_release.md) →

# Merge and Release

The team lead's everyday loop: merge a developer's change into master, then
release it to staging, then to prod.

## Prerequisites

1. [staging_team.md](../targets/staging_team.md) and
   [prod_team.md](../targets/prod_team.md): staging and prod are set up.
2. The first time, do [first_release.md](first_release.md) instead of B
   and C.

## A. Merge

1. Review the change. For a PR, read it on GitHub. For a branch
   in the repo, switch to it and read the changes.
2. Merge it into master. For a PR, click **Merge pull request**.
   For a branch, merge it yourself and push.
3. Switch to master, and pull.

```
# Non-PR: manual merge
git fetch origin
git switch YOUR_BRANCH
git switch master
git merge YOUR_BRANCH
git push

# PR or manual merge (either): bring master up to date
git switch master
git pull
```

## B. Release to Staging

1. List the staging tags. Pick the next number, e.g. **staging_v0.02**.
2. Tag master, and push the tag.
3. Switch to the tag.
4. Check the plan. It shows only what the release changes.
5. Deploy.
6. Check the plan again. All show unchanged.
7. Run apply settings, then the pipeline.
8. Check the pipeline run is green, and its silver tables have records.
9. Switch back to master.

```
# 1-6
git tag -l "staging_*"
git tag YOUR_STAGING_TAG
git push origin YOUR_STAGING_TAG
git switch --detach YOUR_STAGING_TAG
./tools/bundle_plan.ps1 -Target staging
databricks bundle deploy -t staging
./tools/bundle_plan.ps1 -Target staging

# 7-9
databricks bundle run YOUR_DATASET_apply_settings -t staging
databricks bundle run YOUR_DATASET_pipeline -t staging
SELECT count(*) FROM YOUR_CATALOG.silver.YOUR_TABLE
git switch master
```

## C. Release to Prod

1. Tag the staging release you tested, e.g. **prod_v0.2**, and push the
   tag.
2. Switch to the tag.
3. Check the plan. It shows only what the release changes.
4. Deploy.
5. Check the plan again. All show unchanged.
6. Conditional: when the dataset has a fetch job, start its schedule in the
   GUI. It deploys paused.
7. Switch back to master.
8. End.

```
# 1-5
git tag YOUR_PROD_TAG YOUR_STAGING_TAG
git push origin YOUR_PROD_TAG
git switch --detach YOUR_PROD_TAG
./tools/bundle_plan.ps1 -Target prod
databricks bundle deploy -t prod
./tools/bundle_plan.ps1 -Target prod

# 6-7
git switch master
```

---

← [developer.md](developer.md) | [first_release.md](first_release.md) →
