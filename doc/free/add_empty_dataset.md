# Add an Empty Dataset, Free

The Dev version: [add_empty_dataset.md](../procedures/build_dataset/add_empty_dataset.md).

Free can't create a catalog through the bundle. So you make it with SQL,
then bind it: the bundle takes over the catalog that already exists.

## A. Prepare the Files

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

```
$d = "YOUR_DATASET"
$o = "YOUR_OWNER"
cp -r doc/templates/dataset datasets/$d
sed -i "s/YOUR_DATASET/$d/g; s/YOUR_OWNER/$o/g" (grep -rlE "YOUR_DATASET|YOUR_OWNER" datasets/$d)
edit datasets/$d/resources.yml
```

## B. Create the Catalog

1. Create the catalog in the SQL editor.
2. Bind it, so the bundle takes it over.

```
CREATE CATALOG YOUR_DATASET
databricks bundle deployment bind $d $d -t free --auto-approve
```

## C. Deploy and Check

1. Check the plan. All show create, but the catalog shows change. If it
   shows create, the bind failed.
2. Deploy. If the ingest job fails with **No volume is defined**, the new
   inbox isn't visible yet. Wait a few minutes, and deploy again.
3. Check the plan again. All show unchanged.
4. End.

```
./tools/bundle_plan.ps1 -Target free
databricks bundle deploy -t free
./tools/bundle_plan.ps1 -Target free
```
