← [deploy_and_load.md](deploy_and_load.md) | [add_file_log.md](add_file_log.md) →

# Add a Gold Table

Builds a table from silver with a **.sql** file, for SQL people. The
pipeline runs it, and refreshes it on every run.

- Read silver or gold by plain names, like **silver.YOUR_VIEW**. No catalog:
  the pipeline supplies it, so the same file runs on every target.
- A gold table can read another gold table. The pipeline works out the
  order.
- Joins, group-bys and windows all work. See **examples/edsm/tables/**.
- A new or changed **.sql** file takes effect after a deploy.

## Prerequisites

1. The dataset is built and loaded into silver, see
   [build_dataset.md](../build_dataset.md).

## A. Write the Table

1. Set **$d** and **$t**: the dataset and the new gold table.
2. Write the query in the SQL editor, against
   **YOUR_CATALOG.silver.YOUR_VIEW**. Run it until it's right.
3. Copy the gold template into **tables/**, as **gold.YOUR_TABLE.sql**.
4. In it, change the **CHANGE_ME** lines: the comment, and your query.
   - Drop the catalog from the query's names: **silver.YOUR_VIEW**, not
     **YOUR_CATALOG.silver.YOUR_VIEW**.
   - Leave **YOUR_TABLE** alone: a later step replaces it.

```
$d = "YOUR_DATASET"
$t = "YOUR_TABLE"
DESCRIBE YOUR_CATALOG.silver.YOUR_VIEW
cp doc/templates/table/gold_table.sql datasets/$d/tables/gold.$t.sql
edit datasets/$d/tables/gold.$t.sql
```

## B. Add It to the Pipeline

1. In **resources.yml**, when the schemas have no **gold**, add it. Search
   for **# YOUR_DATASET_gold:**.
   - Copy those four lines.
   - Uncomment the copy.
   - Leave **YOUR_DATASET** alone: a later step replaces it.
2. In **resources.yml**, add the table to the pipeline. Search for
   **tables/gold.YOUR_TABLE.sql**.
   - Copy both lines: **# - file:** and the one below it.
   - Uncomment the copy.
   - Leave **YOUR_TABLE** alone: a later step replaces it.
3. Replace **YOUR_DATASET** and **YOUR_TABLE** with the dataset's and the
   table's names, in every file of the dataset's folder.

```
edit datasets/$d/resources.yml
sed -i "/^\s*#/!{s/YOUR_DATASET/$d/g; s/YOUR_TABLE/$t/g}" (grep -rlE "YOUR_DATASET|YOUR_TABLE" datasets/$d)
```

## C. Deploy and Check

1. Check the plan. The pipeline shows change. The first time, the gold
   schema shows create.
2. Deploy.
3. Check the plan again. All show unchanged.
4. Run the pipeline. It refreshes silver, then your table.
5. Ask Genie: "Show YOUR_CATALOG.gold.YOUR_TABLE." Check: records show.
6. End.

```
./tools/bundle_plan.ps1 -Target dev
databricks bundle deploy -t dev
./tools/bundle_plan.ps1 -Target dev
databricks bundle run ${d}_pipeline -t dev
```

---

← [deploy_and_load.md](deploy_and_load.md) | [add_file_log.md](add_file_log.md) →
