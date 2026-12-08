← [add_gold_table.md](add_gold_table.md) | none →

# Add a File Log

Makes a view with one record per table: its latest file's name, row count,
ingest time, path and modification time. Optional.

## Prerequisites

1. The tables are built and loaded: [add_table.md](add_table.md) and
   [deploy_and_load.md](deploy_and_load.md).

## A. Write the View

1. Set **$d** and **$v**: the dataset, and a name for the view, e.g.
   **file_log**.
2. Run the file log tool. **-Comment** says what one record is. The tool
   reads the tables from **conf/onboarding.yml**, adds the modification time
   to each table's entry there, and writes **tables/gold.YOUR_VIEW.sql**.
3. Read the view. It has one block for each table.

```
$d = "YOUR_DATASET"
$v = "YOUR_VIEW"
./tools/file_log.ps1 -Dataset $d -View $v -Comment "YOUR_COMMENT"
edit datasets/$d/tables/gold.$v.sql
```

## B. Add It to the Pipeline

1. Conditional: when the schemas in **resources.yml** have no **gold**, add
   it, as in step B.1 of [add_gold_table.md](add_gold_table.md).
2. In **resources.yml**, search for **tables/gold.YOUR_TABLE.sql**.
   - Copy both lines: **# - file:** and the one below it.
   - Uncomment the copy.
   - In the copy, change **YOUR_TABLE** to the view's name.
3. Replace **YOUR_DATASET** with the dataset's name, in the dataset's
   folder.
4. Search for leftovers outside comments. Nothing shows.

```
edit datasets/$d/resources.yml
sed -i "/^\s*#/!s/YOUR_DATASET/$d/g" (grep -rlE "YOUR_DATASET" datasets/$d)
grep -rnE "YOUR_|CHANGE_ME" datasets/$d | grep -vE ":[0-9]+:\s*(#|--)"
```

## C. Deploy and Check

1. Check the plan. The pipeline shows change. A new gold schema shows create.
2. Deploy.
3. Check the plan again. All show unchanged.
4. Run the apply settings job: the onboarding entries changed.
5. Run the pipeline.
6. Conditional: when the tables were loaded before, full refresh the
   pipeline instead, so earlier files get their modification times. It
   rebuilds every table in the dataset from **raw.files**.
7. Ask Genie: "Show YOUR_CATALOG.gold.YOUR_VIEW." Check: one record per
   table, each with its latest file.
8. End.

```
./tools/bundle_plan.ps1 -Target dev
databricks bundle deploy -t dev
./tools/bundle_plan.ps1 -Target dev
databricks bundle run ${d}_apply_settings -t dev
databricks bundle run ${d}_pipeline -t dev

# Conditional
databricks bundle run ${d}_pipeline -t dev --full-refresh-all
```

A table added later: run step A.2 again. It rewrites the view, so give
**-Comment** again, and keep the **resources.yml** entry.

---

← [add_gold_table.md](add_gold_table.md) | none →
