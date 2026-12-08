# Add Fetch

Downloads a table's file from a URL into the inbox, where the ingest job
takes over. Only prod fetches. Dev never fetches real data. On free,
**tools/upload.ps1** reads the same **fetch.yml**: [upload.md](upload.md).

## Prerequisites

1. The table exists: [build_dataset/add_table.md](build_dataset/add_table.md).

## Steps

1. Set **$d** and **$f**: the dataset and the file's name, e.g.
   **powerPlay.json**. Name the file after the table.
2. In **fetch.yml**, copy the file block, and uncomment the copy. Change
   its **CHANGE_ME** line: the URL. Put **{year}** where the URL has a year.
3. Replace **YOUR_FILE** in the uncommented lines.
4. Check the plan. The fetch job shows change.
5. Deploy. Don't run the fetch job on dev.
6. The team lead releases it, and runs the fetch job on prod:
   [git_flows/lead.md](git_flows/lead.md).
7. To fetch on a schedule, change **pause_status** to **UNPAUSED** in the
   fetch job's **schedule** in **resources.yml**, and release again.
8. End.

```
$d = "YOUR_DATASET"
$f = "YOUR_FILE"
edit datasets/$d/fetch.yml
sed -i "/^\s*#/!s/YOUR_FILE/$f/g" (grep -rlE "YOUR_FILE" datasets/$d)
./tools/bundle_plan.ps1 -Target dev
databricks bundle deploy -t dev
```
