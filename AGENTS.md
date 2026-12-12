# AGENTS.md

Instructions for AI assistants working in this repo: Genie Code, Claude,
Copilot and others. Read this first, then the procedure for the task.

Genie users: add the skill in doc/templates/genie/, which points here. See
doc/procedures/setup/setup_genie.md.

## What This Repo Is

One Databricks Asset Bundle that loads files into Delta tables with
sdp-meta (Databricks Labs). A repo holds one dataset, a folder under
**datasets/**, with its own catalog, jobs and pipeline. The same code deploys to dev,
staging and prod; the target sets the catalog prefix and the bucket.

This repo is upstream: it ships no dataset and deploys nothing. Each dataset
gets its own clone, see doc/procedures/start_repo.md, with a copy from
**examples/** or one built there. The docs support one dataset per repo.

How data flows:

1. A file lands in the inbox volume, **raw.inbox**. The fetch job downloads
   it from a URL in **fetch.yml**; **tools/upload.ps1** sends it, from the
   same list; a file can also be copied in.
2. The ingest job's router moves it to **raw.files/YOUR_TABLE/**, adding a time
   stamp to its name. A file is named after its table, e.g. **loan.csv**; a table
   listed with a star in the router's **--names**, e.g. **financials***, also
   takes **financials_q1.csv**. Files the router
   can't match go to **inbox/unknown_files**. Nothing in raw.files is ever
   deleted.
3. The pipeline, run by sdp-meta, reads raw.files into **bronze.YOUR_TABLE**,
   all strings, then **silver.YOUR_TABLE_history**, typed, with SCD2 history.
   Its settings come from **conf/**, loaded into tables by the apply
   settings job. On staging with **point_to_prod** true, it reads prod's raw.files.
4. The pipeline also runs the SQL files under **tables/**. Each
   **tables/silver.YOUR_TABLE.sql** makes the view **silver.YOUR_TABLE**, the
   current records. Other files build more tables, usually in **gold**,
   and may read those views.

```
databricks.yml                                 bundle and variables; includes targets/ and datasets/*/resources.yml
datasets/YOUR_DATASET/resources.yml            catalog, schemas, volumes, jobs, pipeline
datasets/YOUR_DATASET/conf/                    onboarding.yml, silver_transformations/YOUR_TABLE.yml,
                                               bronze_expectations/YOUR_TABLE.yml, silver_expectations/YOUR_TABLE.yml
datasets/YOUR_DATASET/fetch.yml                what the fetch job and tools/upload.ps1 download
datasets/YOUR_DATASET/tables/                  SQL the pipeline runs: one silver.YOUR_TABLE.sql view per table,
                                               plus extra tables, e.g. edsm's gold layer
datasets/YOUR_DATASET/downgraded/              dev only: one stripped file per table, the real files with the data removed
datasets/YOUR_DATASET/genie.yml                optional Genie agent over silver and gold; added after the first load
examples/                                      finished datasets to copy into datasets/; never deployed
shared/                                        python the jobs run: router, fetch, the pipeline runner
targets/*.local.yml                            targets, git-ignored, with the bucket names
doc/procedures/                                step-by-step procedures
doc/templates/                                 files to copy
tools/                                         bundle_plan.ps1, govern_catalogs.ps1, upload.ps1, file_log.ps1
```

## Which Procedure

| Task                                    | Procedure                                              |
|-----------------------------------------|--------------------------------------------------------|
| Set up a laptop and the CLI             | doc/procedures/setup.md                                |
| Start a dataset's repo from this one    | doc/procedures/start_repo.md                           |
| Add an empty dataset                    | doc/procedures/build_dataset/add_empty_dataset.md      |
| Add a table to an existing dataset      | doc/procedures/build_dataset/add_table.md              |
| Deploy and load a dataset's tables      | doc/procedures/build_dataset/deploy_and_load.md        |
| Fetch a table's file from a URL (prod)  | doc/procedures/add_fetch.md                            |
| Add a data quality rule                 | doc/procedures/add_rules.md                            |
| Skip a bad file                         | doc/procedures/skip_bad_file.md                        |
| Branch, merge and release a change      | doc/procedures/git_flows/README.md                     |
| First release, to staging and prod      | doc/procedures/git_flows/first_release.md              |
| Get this template's new fixes           | doc/procedures/upstream.md                             |
| Add a Genie agent to a dataset          | doc/procedures/add_genie.md                            |
| Downgrade a prod file for dev           | doc/procedures/build_dataset/downgrade.md              |
| Upload files to a dataset's inbox       | doc/procedures/upload.md                               |
| Custom Python for one dataset           | doc/procedures/add_custom_code.md                      |
| Set up a target: dev, staging, prod     | doc/procedures/targets/README.md                       |
| Keep a dataset's inbox or files in S3   | doc/procedures/targets/s3_volumes.md                   |
| Practice at home on Free Edition        | doc/free/README.md                                       |
| Fix an unknown file or a pipeline error | doc/procedures/troubleshooting.md                      |
| Add a gold SQL table, for SQL people    | doc/procedures/build_dataset/add_gold_table.md         |
| Log each table's latest file            | doc/procedures/build_dataset/add_file_log.md           |

## Build From the Templates

- The dataset is a copy of **doc/templates/dataset/**, with YOUR_DATASET
  and YOUR_OWNER replaced and the CHANGE_ME lines written.
- A new table adds to each file below. Onboarding takes an appended
  template, and the per-table files are copied from doc/templates/table/.
  **resources.yml** keeps commented lines for the next table: copy them,
  uncomment the copy, and leave the commented ones in place.
  - conf/onboarding.yml: append a template from doc/templates/onboarding/,
    cloudfiles_scd2.yml (history) or cloudfiles_scd1.yml (latest version of each record, without full history), with the next
    data_flow_id.
  - conf/silver_transformations/YOUR_TABLE.yml: copied from doc/templates/table/, with the casts.
  - conf/bronze_expectations/YOUR_TABLE.yml: copied from doc/templates/table/
  - conf/silver_expectations/YOUR_TABLE.yml: copied from doc/templates/table/
  - resources.yml: one name in the router's **--names** list.
  - tables/silver.YOUR_TABLE.sql: copied from doc/templates/table/, and listed in
    the pipeline's **libraries** in resources.yml.
- Don't invent a layout. When unsure, copy **examples/edsm/**: several
  tables, gzipped files, and a gold layer.
- Joins, group-bys and windows can't go in sdp-meta's YAML. Put them in SQL
  files under **tables/**, listed as pipeline libraries, in the gold schema;
  see doc/procedures/build_dataset/add_gold_table.md.
- Custom Python is a last resort: a dataset gets its own pipeline runner.

## Names

- Catalog: `${var.catalog_prefix}YOUR_DATASET`. On prod, no prefix:
  treasury. Dev adds a first name: dev_jim_treasury.
  Staging: staging_treasury.
- Schemas: raw, bronze, silver, sdp_meta, and gold when there are SQL tables.
  Volumes: raw.inbox, raw.files, sdp_meta.conf.
- Jobs: "${var.catalog_prefix}YOUR_DATASET - ingest", "- apply settings", "- fetch".
  Pipeline: "${var.catalog_prefix}YOUR_DATASET - pipeline". On prod the prefix is
  empty, e.g. "treasury - ingest"; on dev, "dev_jim_treasury - ingest".
- Tables: bronze.YOUR_TABLE, silver.YOUR_TABLE_history, view silver.YOUR_TABLE.
- Blanks in templates: YOUR_BUNDLE, YOUR_DATASET, YOUR_OWNER, YOUR_CATALOG, YOUR_TABLE,
  YOUR_FILE, YOUR_TARGET. CHANGE_ME marks a line to write yourself.
- Tags on every job and pipeline: dataset, role (ingest, apply_settings,
  fetch, pipeline), owner.
- `databricks bundle run` takes the key from resources.yml, e.g.
  edsm_pipeline, not the name the GUI shows.

## Rules

Checking:

- After every change: `./tools/bundle_plan.ps1 -Target <target>`, deploy, plan
  again. The second plan shows all unchanged.
- A change to **conf/** needs a deploy, then the apply settings job. A change
  to **resources.yml** needs only a deploy.
- A full refresh rebuilds every table from raw.files. It costs compute, and
  edsm has over a million records. Ask before running one on a big dataset.

Safety:

- Never commit bucket names, hosts or tokens. They live in
  **targets/*.local.yml**, which git ignores. A fresh clone has no targets
  file: copy **doc/templates/target/targets.team.local.yml** and
  **targets.me.local.yml**, and fill them in.
- Deploy to your own dev. Staging and prod get releases, by tag, from
  the team lead; see doc/procedures/git_flows/.
- Never delete a file from raw.files. To skip a bad file, list it in the
  dataset's **not_a_bad_file** rule, then full refresh.

Jobs and pipelines:

- Every compute task sets `disable_auto_optimization: true`, so it fails
  once with no retries. Pipeline tasks ignore it, so they don't set it.
- Dev and staging set `presets: pipelines_development: true`, so a
  failed update stops. Never use `mode: development` or
  `presets.name_prefix`: they rename the schemas and break the volume paths.
- The **genie.yml** include in **databricks.yml** starts commented, because
  Genie refuses an agent whose tables are missing. Uncomment it after the
  first load, see doc/procedures/add_genie.md.
- Comment every catalog, schema, volume and table. Catalog comments are
  markdown: blank lines between sentences, bullets for lists.

Data quality rules:

- Rules: one file per table, bronze and silver. Bronze rules are on string
  columns: try_cast tests whether one reads as a number or date. Silver
  rules are on typed columns.
- `expect` counts a bad record, `expect_or_drop` removes it,
  `expect_or_fail` stops the pipeline. Fail when a partial load would
  mislead: it stops every table in the dataset until the bad file is
  skipped. Otherwise drop or count.

Targets:

- Enterprise: the bundle makes the catalog in the target's bucket. Prod's
  files come from the fetch job. Dev gets only downgraded files, from
  tools/upload.ps1 with -Downgraded; never run fetch on dev.
- raw.inbox and raw.files are managed volumes. A team can keep either in its
  own S3 bucket, per target and dataset, by uncommenting lines in
  targets.team.local.yml. Choose before the dataset's first deploy, see
  doc/procedures/targets/s3_volumes.md.
- Staging: **point_to_prod** starts false, so its pipelines read staging's
  own raw.files. Set to true, they read prod's raw.files, e.g.
  treasury.raw.files: the apply settings job's point_files task writes
  prod's path into the settings. Then staging's own inbox and raw.files
  stay empty, so the lead runs its pipelines by hand.
- Every target: after the first deploy, run
  `./tools/govern_catalogs.ps1 -Target <t>`. It binds the catalog to the
  workspace, isolates it, turns on data classification, except for raw,
  bronze and sdp_meta, and turns on data quality monitoring for silver and
  gold, or the schemas in `-Schemas`. On prod, add `-StagingWorkspace`, so
  staging can read the catalog's raw.files.
- Grants: the catalog's **grants** in resources.yml give run_as
  ALL_PRIVILEGES, the deployer MANAGE and read, **team_group** read, and
  account users USE_CATALOG. On prod, run_as is the sp, so only it writes.
  Deploys reset catalog grants. The data steward grants on schemas and
  tables, in the GUI or Ontos.

## Commands

- The procedures' commands are PowerShell (pwsh), on Windows and Mac alike.
- Windows: `py`, not `python3`; GNU grep and sed from scoop; `edit` opens
  the editor.

## Writing

- Short sentences, plain words, actor before action. Cut extra words.
- Procedures: numbered steps, then one code block of commands only, in step
  order. Blanks in **bold**. See doc/procedures/ for examples.
- Commits: short subject, blank line, short bullets.
