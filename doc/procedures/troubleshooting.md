# Troubleshooting

Fixes for two problems. Each section stands alone.

## Check Unknown Files

The router moves a file it can't match to a table into **inbox/unknown_files/**.
Its name must be a table's name, e.g. **powerPlay.json**. A table listed with
a star in **--names**, e.g. **financials***, also takes **financials_q1.csv**.

1. List the unknown files.
2. If the name is wrong, move the file back to the inbox with the right
   name. The ingest job runs.
3. If it is a new table, add the table first: see
   [add_table.md](build_dataset/add_table.md).
4. End.

```
databricks fs ls dbfs:/Volumes/YOUR_CATALOG/raw/inbox/unknown_files -p YOUR_TARGET
databricks fs mv dbfs:/Volumes/YOUR_CATALOG/raw/inbox/unknown_files/YOUR_FILE dbfs:/Volumes/YOUR_CATALOG/raw/inbox/YOUR_FILE -p YOUR_TARGET
```

## Table Is Managed by Another Pipeline

Only the pipeline that made a table can update it. If the bundle loses its
pipeline, e.g. after a deploy that stopped partway, it makes a new one, and
the new one fails on the old tables. The error names the old pipeline's
number.

1. Look up the old pipeline by its number.
2. If it exists, bind it to the bundle key. Then delete the new, empty
   pipeline in the GUI: the one created later.
3. If it doesn't exist, drop each table the error names. raw.files keeps
   every file, so nothing is lost.
4. Run the pipeline. It rebuilds what you dropped. If another table fails
   with the same number, drop it too, and run again.
5. Check the plan. All show unchanged.
6. End.

```
databricks pipelines get YOUR_PIPELINE_ID -p YOUR_TARGET
databricks bundle deployment bind YOUR_DATASET_pipeline YOUR_PIPELINE_ID -t YOUR_TARGET --auto-approve
DROP TABLE YOUR_CATALOG.YOUR_SCHEMA.YOUR_TABLE;
databricks bundle run YOUR_DATASET_pipeline -t YOUR_TARGET
./tools/bundle_plan.ps1 -Target YOUR_TARGET
```
