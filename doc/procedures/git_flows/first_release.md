← [lead.md](lead.md) | none →

# First Release

Releases the first change to staging and prod at once. Staging has nothing
to read until prod has files, so this skips the staging test. Every later
release follows [lead.md](lead.md).

## Prerequisites

1. [staging_team.md](../targets/staging_team.md) and
   [prod_team.md](../targets/prod_team.md): staging and prod are set up.
2. The change is merged into master, and tested in dev.

## Steps

1. Switch to master, and pull.
2. Tag master for both, e.g. **staging_v0.01** and **prod_v0.1**, and push
   the tags.
3. Switch to the tag.
4. Choose where the volumes go.
   - For S3, do [s3_volumes.md](../targets/s3_volumes.md) for staging and
     prod now.
5. Check the plan, deploy staging, and check again.
6. Govern staging.
7. Check the plan, deploy prod, and check again.
8. Govern prod, with the staging workspace id.
9. Run apply settings on prod. The ingest job and the
   pipeline start when the files land.
10. Switch back to master.
11. End.

```
git switch master
git pull
git tag YOUR_STAGING_TAG
git tag YOUR_PROD_TAG YOUR_STAGING_TAG
git push origin YOUR_STAGING_TAG YOUR_PROD_TAG
git switch --detach YOUR_PROD_TAG
./tools/bundle_plan.ps1 -Target staging
databricks bundle deploy -t staging
./tools/bundle_plan.ps1 -Target staging
./tools/govern_catalogs.ps1 -Target staging
./tools/bundle_plan.ps1 -Target prod
databricks bundle deploy -t prod
./tools/bundle_plan.ps1 -Target prod
./tools/govern_catalogs.ps1 -Target prod -StagingWorkspace YOUR_WORKSPACE_ID
databricks bundle run YOUR_DATASET_apply_settings -t prod
git switch master
```

---

← [lead.md](lead.md) | none →
