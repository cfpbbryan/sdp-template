← [downgrade.md](downgrade.md) | [deploy_and_load.md](deploy_and_load.md) →

# Add a Table

Adds a table to a dataset: bronze, silver and, for SCD2, a current view.
Onboarding takes a template per style, appended to its file. The other
per-table files are copied from templates. **resources.yml** keeps commented
lines per table; you copy them, and uncomment the copy. Dev loads the table from a downgraded file, never from
real data.

Deploy and load come next, in [deploy_and_load.md](deploy_and_load.md): once
for all your tables, or after each one. To do it after each table, skip
ahead to that procedure when you finish this one.

To copy commented lines, and uncomment the copy:

- vim: on the first line, type **V**, go to the last line, and type **y**.
  Go to the line to paste after, and type **p**. Then type
  **:'[,']s/# //**
- VS Code: select the lines, and press **Ctrl+C**. Click the end of the
  line to paste after, press **Enter**, then **Ctrl+V**. Select the pasted
  lines, and press **Ctrl+/**.

## A. Prepare

1. Set **$d** and **$t**: the dataset and the table.
2. Make the table's downgraded file, with
   [downgrade.md](downgrade.md), unless you already did. It goes in
   **datasets/YOUR_DATASET/downgraded/**. It shows the file's format and
   columns, for the steps below.

```
$d = "YOUR_DATASET"
$t = "YOUR_TABLE"

# Now do downgrade.md, unless you already did
```

## B. Fill In the Files

> **WARNING:** Leave **YOUR_DATASET** and **YOUR_TABLE** alone. Section C replaces them.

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
      1. For the casts, give Genie the downgraded file, and ask for the
         select lines. Tell it each column's type: the file has no values to
         show it.

```
cp doc/templates/table/silver_transformations.yml datasets/$d/conf/silver_transformations/$t.yml
edit datasets/$d/conf/silver_transformations/$t.yml
```

4. In **resources.yml**, add the table in two places:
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

5. Make the table's view.
   - **WARNING:** For **SCD1**, skip this step: the silver table is already the current data.
   1. Copy the view template into **tables/**.
   2. Change only its **CHANGE_ME** line.

```
cp doc/templates/table/silver_view.sql datasets/$d/tables/silver.$t.sql
edit datasets/$d/tables/silver.$t.sql
```

6. Copy the bronze rules template into **conf/bronze_expectations/**.

```
cp doc/templates/table/bronze_expectations.yml datasets/$d/conf/bronze_expectations/$t.yml
```

7. Copy the silver rules template into **conf/silver_expectations/**.
   Change the **CHANGE_ME** line: the key every record needs.

```
cp doc/templates/table/silver_expectations.yml datasets/$d/conf/silver_expectations/$t.yml
edit datasets/$d/conf/silver_expectations/$t.yml
```

## C. Replace and Final Check

1. Replace **YOUR_DATASET** and **YOUR_TABLE** with the dataset's and
   the table's names, in every file of the dataset's folder. It changes
   the lines you appended to **onboarding.yml**, which carry both, the
   ones you uncommented in **resources.yml**, and the four files you copied.
2. Search for leftovers outside comments. Nothing shows.
3. End.

```
sed -i "/^\s*#/!{s/YOUR_DATASET/$d/g; s/YOUR_TABLE/$t/g}" (grep -rlE "YOUR_DATASET|YOUR_TABLE" datasets/$d)
grep -rnE "YOUR_|CHANGE_ME" datasets/$d | grep -vE ":[0-9]+:\s*(#|--)"
```

---

← [downgrade.md](downgrade.md) | [deploy_and_load.md](deploy_and_load.md) →
