# Templates

Files to copy when you add something. Each folder holds one kind of
thing. A procedure in [doc/procedures/](../procedures/README.md) says which template to copy,
where to, and what to fill in.

## Blanks

```
YOUR_DATASET   the dataset's name, e.g. treasury.
YOUR_CATALOG   the dataset's catalog, e.g. treasury on free and prod, dev_jim_treasury on dev.
YOUR_OWNER     who to ask about a dataset, e.g. Bryan Harris.
YOUR_TABLE     the table's name, e.g. yieldCurve. Also its file in the inbox.
YOUR_TARGET    the target: free, dev, staging or prod.
YOUR_FILE      a file's name, e.g. yieldCurve.xml.
CHANGE_ME      a line to write yourself. Replace CHANGE_ME and its
               hint with your own words.
```

After filling in a template, search the new file for `YOUR_` and `CHANGE_ME`.
Nothing should be left.

## Folders

Each new kind of thing adds a folder here, and a line to this list
saying what it is for.

- [pc/](pc/profile.ps1): PowerShell profile lines, plus [a WezTerm config](pc/wezterm.lua).
- [mac/](mac/profile.ps1): PowerShell profile lines, for a Mac.
- [vscode/](vscode/settings.jsonc): VS Code settings.
- [databricks/](databricks/databrickscfg): Databricks CLI profiles for dev, staging and prod. Fill in the blanks.
- [aws/](aws/config): AWS CLI profiles for dev, staging and prod, with single sign-on. Fill in the blanks.
- [genie/](genie/sdp-template/SKILL.md): a Genie Code skill that points at AGENTS.md.
- [target/](target/): targets.free.local.yml for free, targets.team.local.yml for dev, staging and prod with targets.me.local.yml for your own prefix, plus [the catalog's targets section](target/catalog_targets.yml).
- [dataset/](dataset/resources.yml): a whole dataset, ready to copy. Per-table blocks are commented out; copy one for each table.
- [table/](table/bronze_expectations.yml): one table's files, copied into a dataset: [bronze rules](table/bronze_expectations.yml), [silver rules](table/silver_expectations.yml), [the view](table/silver_view.sql), and [a gold table](table/gold_table.sql).
- [onboarding/](onboarding/cloudfiles_scd2.yml): one table's onboarding entry per style, appended to a dataset's conf/onboarding.yml: cloudfiles_scd2.yml keeps history, cloudfiles_scd1.yml keeps the latest version of each record, without full history.
- [custom_runner/](custom_runner/init_sdp_meta_pipeline.py): a pipeline runner with custom code, for one dataset.
