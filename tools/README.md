# Tools

Scripts you run from the repo's root folder.

- [bundle_plan.ps1](bundle_plan.ps1): shows what a deploy would do.
- [upload.ps1](upload.ps1): sends a dataset's files to its inbox. With **-Downgraded**, the files in its **downgraded/** folder. Without, it downloads what its **fetch.yml** lists, as the fetch job does.
- [file_log.ps1](file_log.ps1): writes a dataset's file log, one view with a record per table: its latest file's name, row count, ingest time, path and modification time. It reads the tables from **conf/onboarding.yml**, and adds the modification time to each entry there.
- [govern_catalogs.ps1](govern_catalogs.ps1): binds the catalog to the workspace, isolates it, turns on data classification (except for raw, bronze and sdp_meta), and turns on data quality monitoring for silver and gold. Skips what's already done. Prints one row per catalog, with a column for each step: a check if it is on, a cross if it failed, a minus if there is no schema to watch.

## Usage

Run each from the repo's root folder. **YOUR_TARGET** is dev, staging or prod.

```
./tools/bundle_plan.ps1 -Target YOUR_TARGET
./tools/bundle_plan.ps1 -Target YOUR_TARGET -v
./tools/govern_catalogs.ps1 -Target YOUR_TARGET
./tools/govern_catalogs.ps1 -Target YOUR_TARGET -v
./tools/govern_catalogs.ps1 -Target YOUR_TARGET -Schemas bronze,silver,gold
./tools/govern_catalogs.ps1 -Target prod -StagingWorkspace YOUR_WORKSPACE_ID
./tools/upload.ps1 -Dataset YOUR_DATASET -Target YOUR_TARGET
./tools/upload.ps1 -Dataset YOUR_DATASET -Target dev -Downgraded
./tools/upload.ps1 -Dataset YOUR_DATASET -Target dev -Downgraded -v
./tools/file_log.ps1 -Dataset YOUR_DATASET -View YOUR_VIEW -Comment "YOUR_COMMENT"
```

- The tools use the bundle in your current folder. Check where you are.
- **-v** adds the bundle keys to the plan. For govern_catalogs, it prints every step. For upload, it adds the downloads and the CLI's own output.
- **-Schemas** picks the schemas to monitor, instead of silver and gold. A schema that doesn't exist is reported.
- **-View** names the file log's view, and **-Comment** says what one record is. The tool replaces the view file each time.
- **-Dataset** names the folder under **datasets/**. **upload.ps1** needs PyYAML, to read **fetch.yml**.
- **-StagingWorkspace** is for prod only. It lets staging read the catalog's raw.files.
