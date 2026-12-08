← none | [downgrade.md](downgrade.md) →

# Add an Empty Dataset

Adds an empty dataset from the whole dataset template: catalog, schemas, volumes,
jobs and pipeline. Tables come next, in [add_table.md](add_table.md).

The bundle creates the catalog, in the bucket the targets file names.

1. Set **$d** to the dataset's name, and **$o** to its owner, e.g. a
   person or team to ask about the data. The commands below use them.
2. Copy the dataset template into **datasets/**.
3. Replace **YOUR_DATASET** and **YOUR_OWNER** in every file.
   **YOUR_OWNER** is just a person's name, e.g. **Jane Doe**: who to ask
   about the dataset. It goes in the catalog's comment and in each job's
   tags.
4. Change the **CHANGE_ME** lines in **resources.yml**: the top line and
   the catalog's comment. For the comment, give Genie the About link and
   ask for a draft.
5. To keep **raw.inbox** or **raw.files** in S3, do
   [s3_volumes.md](../targets/s3_volumes.md) now. Otherwise skip this step.
6. Check the plan. All show create.
7. Deploy. If the ingest job fails with **No volume is defined**, the new
   inbox isn't visible yet. Wait a few minutes, and deploy again.
8. Check the plan again. All show unchanged.
9. Bind the catalog, and turn on classification and monitoring.
10. End.

```
$d = "YOUR_DATASET"
$o = "YOUR_OWNER"
cp -r doc/templates/dataset datasets/$d
sed -i "s/YOUR_DATASET/$d/g; s/YOUR_OWNER/$o/g" (grep -rlE "YOUR_DATASET|YOUR_OWNER" datasets/$d)
edit datasets/$d/resources.yml
./tools/bundle_plan.ps1 -Target dev
databricks bundle deploy -t dev
./tools/bundle_plan.ps1 -Target dev
./tools/govern_catalogs.ps1 -Target dev
```

---

← none | [downgrade.md](downgrade.md) →
