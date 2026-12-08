# Add a Table, Free

The Dev version: [add_table.md](../procedures/build_dataset/add_table.md). It
also says how to copy commented lines, and uncomment the copy.

## A. Prepare

1. Set **$d**, **$t** and **$f**: the dataset, the table, and its file,
   e.g. **powerPlay.json**. Name the file after the table.
2. Have a sample of the table's file. It shows the file's format and
   columns, for the steps below.

```
$d = "YOUR_DATASET"
$t = "YOUR_TABLE"
$f = "YOUR_FILE"
```

## B. Fill In the Files

> **WARNING:** Leave **YOUR_DATASET**, **YOUR_TABLE** and **YOUR_FILE** alone. Section C replaces them.

1. Add the table's onboarding entry:
   1. Pick a template:
      - **cloudfiles_scd1.yml** keeps the latest version of each record, without full history. Old records are not removed.
      - **cloudfiles_scd2.yml** keeps every version.
   2. Append it to **conf/onboarding.yml**: run the one command for your pick.
   3. Remove the carriage returns the append adds.
   4. Change its **CHANGE_ME** lines.

```
# Either SCD1
cat doc/templates/onboarding/cloudfiles_scd1.yml >> datasets/$d/conf/onboarding.yml
# or SCD2
cat doc/templates/onboarding/cloudfiles_scd2.yml >> datasets/$d/conf/onboarding.yml
dos2unix datasets/$d/conf/onboarding.yml
edit datasets/$d/conf/onboarding.yml
```

2. Conditional: when the file has no header row, name its columns:
   1. Make **conf/ddl/YOUR_TABLE.ddl**, one line per column, like
      **colname string,** with a comma after each but the last.
      - Every type is **string**: casts happen in silver, never in bronze.
   2. In **onboarding.yml**, uncomment **source_schema_path**.

```
mkdir datasets/$d/conf/ddl
edit datasets/$d/conf/ddl/$t.ddl
edit datasets/$d/conf/onboarding.yml
```

3. Add the table's casts file:
   1. Copy the casts template into **conf/silver_transformations/**.
   2. Change its **CHANGE_ME** lines.
      - **WARNING:** For **SCD1**, delete the text **"_history"** from its **target_table** value.
      1. For the casts, give Genie the sample file, and ask for the select
         lines. Tell it each column's type: the file has no values to show it.

```
cp doc/templates/table/silver_transformations.yml datasets/$d/conf/silver_transformations/$t.yml
edit datasets/$d/conf/silver_transformations/$t.yml
```

4. In **fetch.yml**, add the table's file:
   1. Copy the commented block, and uncomment the copy.
   2. Change its **CHANGE_ME**: where to download it.

```
edit datasets/$d/fetch.yml
```

5. In **resources.yml**, add the table in two places:
   1. Search for **# - YOUR_TABLE**.
      1. Copy that line.
      2. Uncomment the copy.
   2. Search for **# - file:**.
      - **WARNING:** For **SCD1**, skip this: it has no view.
      1. Copy both lines: **# - file:** and the one below it.
      2. Uncomment the copy.

```
edit datasets/$d/resources.yml
```

6. Make the table's view.
   - **WARNING:** For **SCD1**, skip this step: the silver table is already the current data.
   1. Copy the view template into **tables/**.
   2. Change only its **CHANGE_ME** line.

```
cp doc/templates/table/silver_view.sql datasets/$d/tables/silver.$t.sql
edit datasets/$d/tables/silver.$t.sql
```

7. Copy the bronze rules template into **conf/bronze_expectations/**.

```
cp doc/templates/table/bronze_expectations.yml datasets/$d/conf/bronze_expectations/$t.yml
```

8. Copy the silver rules template into **conf/silver_expectations/**.
   Change the **CHANGE_ME** line: the key every record needs.

```
cp doc/templates/table/silver_expectations.yml datasets/$d/conf/silver_expectations/$t.yml
edit datasets/$d/conf/silver_expectations/$t.yml
```

## C. Replace and Final Check

1. Replace **YOUR_DATASET**, **YOUR_TABLE** and **YOUR_FILE** with the
   dataset's, the table's and the file's names, in every file of the
   dataset's folder. It changes the lines you appended to **onboarding.yml**,
   the ones you uncommented in **fetch.yml** and **resources.yml**, and the
   four files you copied.
2. Search for leftovers outside comments. Nothing shows.

```
sed -i "/^\s*#/!{s/YOUR_DATASET/$d/g; s/YOUR_TABLE/$t/g; s/YOUR_FILE/$f/g}" (grep -rlE "YOUR_DATASET|YOUR_TABLE|YOUR_FILE" datasets/$d)
grep -rnE "YOUR_|CHANGE_ME" datasets/$d | grep -vE ":[0-9]+:\s*(#|--)"
```

## D. Deploy

1. Check the plan. The ingest job and the pipeline show change. Nothing
   else changes.
2. Deploy.
3. Check the plan again. All show unchanged.

```
./tools/bundle_plan.ps1 -Target free
databricks bundle deploy -t free
./tools/bundle_plan.ps1 -Target free
```

## E. Load

1. Run the upload tool. It sends every file **fetch.yml** lists, not just the new
   table's; repeats add no new versions. The ingest job runs, and skips
   the new table: its settings come next.
2. Run the apply settings job. Apply settings after the file lands: the
   pipeline fails on a new table with no files.
3. Run the ingest job by hand. The run is green.

```
./tools/upload.ps1 -Dataset $d -Target free
databricks bundle run ${d}_apply_settings -t free
databricks bundle run ${d}_ingest -t free
```

## F. Verify

1. Ask Genie: "How many records are in YOUR_CATALOG.silver.YOUR_TABLE_history?" For SCD1, skip this.
2. Ask Genie: "How many records are in YOUR_CATALOG.silver.YOUR_TABLE?"
3. End.
