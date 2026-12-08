← [add_table.md](add_table.md) | [add_gold_table.md](add_gold_table.md) →

# Deploy and Load

Deploys the dataset's files, loads its downgraded files, and checks each
table. Do it once for all your tables, or after each one.

## Prerequisites

1. Each table to load is added, see [add_table.md](add_table.md).

## A. Deploy

1. Set **$d**: the dataset.
2. Check the plan. The ingest job and the pipeline show change. Nothing
   else changes.
3. Deploy.
4. Check the plan again. All show unchanged.

```
$d = "YOUR_DATASET"
./tools/bundle_plan.ps1 -Target dev
databricks bundle deploy -t dev
./tools/bundle_plan.ps1 -Target dev
```

## B. Load

1. Send the files: run **tools/upload.ps1** with **-Dataset YOUR_DATASET**,
   **-Target dev** and **-Downgraded**, see [upload.md](../upload.md). It sends every file in
   **downgraded/**. The ingest job runs, and skips a new table: its
   settings come next.
2. Run the apply settings job. Apply settings after the file lands: the
   pipeline fails on a new table with no files.
3. Run the ingest job by hand. The run is green.

```
./tools/upload.ps1 -Dataset $d -Target dev -Downgraded
databricks bundle run ${d}_apply_settings -t dev
databricks bundle run ${d}_ingest -t dev
```

## C. Verify

For each table you added:

1. Ask Genie: "How many records are in YOUR_CATALOG.silver.YOUR_TABLE_history?" For SCD1, skip this.
2. Ask Genie: "How many records are in YOUR_CATALOG.silver.YOUR_TABLE?"
3. End.

---

← [add_table.md](add_table.md) | [add_gold_table.md](add_gold_table.md) →
