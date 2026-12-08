# Procedures

Start here: this builds a fully functional dataset. After each step, come back to this page and go to the next one.

1. [setup.md](setup.md): set up the computer and CLI.
2. [start_repo.md](start_repo.md): make your own repo from the template.
3. [targets/](targets/README.md): set up a target: dev, staging or prod.
   - First: everyone sets up dev, see [dev_team.md](targets/dev_team.md).
   - After your dataset works on dev: the team lead sets up staging, see [staging_team.md](targets/staging_team.md).
   - After staging passes: the team lead sets up prod, see [prod_team.md](targets/prod_team.md).
4. [build_dataset.md](build_dataset.md): add the dataset and its first tables, from the dataset template.
5. [git_flows/](git_flows/README.md): make changes, and promote them from dev to staging to prod.

Then, as needed:

- [add_custom_code.md](add_custom_code.md): give one dataset its own Python, beyond what the YAML can do.
- [add_fetch.md](add_fetch.md): fetch a table's file from a URL, on prod.
- [add_file_log.md](build_dataset/add_file_log.md): add a view of each table's latest file.
- [add_genie.md](add_genie.md): give a dataset a Genie agent, after its first load.
- [add_gold_table.md](build_dataset/add_gold_table.md): for SQL people: add a gold table on top of silver.
- [add_rules.md](add_rules.md): add a data quality rule: warn, drop, or fail.
- [add_table.md](build_dataset/add_table.md): add one more table to a dataset.
- [deploy_and_load.md](build_dataset/deploy_and_load.md): deploy a dataset's files, load its downgraded files, and check each table.
- [downgrade.md](build_dataset/downgrade.md): strip a prod file to its bare shape, for dev.
- [skip_bad_file.md](skip_bad_file.md): skip a bad file, and load a fixed copy.
- [troubleshooting.md](troubleshooting.md): fix an unknown file, or a table another pipeline manages.
- [upload.md](upload.md): send a dataset's files to its inbox, and check the load.
- [upstream.md](upstream.md): get this template's new fixes into your repo, and rebase your branch on them.

## Details

[add_custom_code.md](add_custom_code.md): Most datasets need only YAML. One that needs Python gets its own copy of the pipeline runner.

[add_fetch.md](add_fetch.md): Downloads a table's file from a URL into the inbox, on prod only. Dev loads downgraded files instead, so add_table.md doesn't touch fetching.

[add_file_log.md](build_dataset/add_file_log.md): Optional. A view with one record per table: its latest file's name, row count, ingest time, path and modification time. A tool writes it from the onboarding file.

[add_genie.md](add_genie.md): A Genie agent answers questions about one dataset in plain English. It goes in after the pipeline's first run, because Genie needs the tables to exist.

[add_gold_table.md](build_dataset/add_gold_table.md): For SQL people. You write a .sql file that builds a gold table on top of silver. The pipeline runs it in the right order, and refreshes it on every run.

[add_rules.md](add_rules.md): Rules check every record. A warn rule counts odd records, a drop rule removes records you can't use, and a fail rule stops the pipeline on a broken file.

[add_table.md](build_dataset/add_table.md): Adds one more table to a dataset that exists. You start from the table's downgraded file, fill in the dataset's files, deploy, and load it. It's the part of build_dataset.md you repeat for each table.

[build_dataset.md](build_dataset.md): You copy one folder and fill in the blanks, then add each table. [add_table.md](build_dataset/add_table.md) adds another table later.

[deploy_and_load.md](build_dataset/deploy_and_load.md): Deploys the dataset's files, sends its downgraded files, applies the settings and runs the ingest job. Then it checks each table in Genie. Do it once for all your tables, or after each one.

[downgrade.md](build_dataset/downgrade.md): Strips the data out of a copy of a prod file and keeps its format, encoding and header. Dev gets the stripped file, never real data.

[git_flows/](git_flows/README.md): The promotion path, from a change to dev, staging and prod. A developer branches, tests in dev and shares the change, by PR from a fork or by pushing a branch. The lead merges it and releases it to staging, then prod.

[setup.md](setup.md): This is a basic setup of your laptop so you can do things like grep and sed even if you're on Windows. It also sets up things like an edit alias so all users edit files with the same command. This way procedures can be more common between Apple and PC.

[skip_bad_file.md](skip_bad_file.md): This skips a bad file without deleting it, since nothing in raw/files is ever deleted. If the pipeline stopped on the file, you fix a copy and upload it. If its records already landed, a full refresh takes them out.

[start_repo.md](start_repo.md): Make a repo from this one, for one dataset.

[targets/](targets/README.md): One procedure per target. dev_team.md sets up the dev target, and everyone does that. The team lead sets up staging and prod. You'll see how each target names its own bucket, so all three targets use the same code.

[troubleshooting.md](troubleshooting.md): Two fixes. An unknown file is one the router couldn't match to a table, so you rename it and move it back to the inbox. A table another pipeline manages is an old pipeline's table that a new pipeline can't update, so you bind the old pipeline or drop the table.

[upload.md](upload.md): Sends a dataset's files to its inbox with tools/upload.ps1. On dev it sends the downgraded files. On free it downloads the files fetch.yml lists first. Then it checks the ingest job ran and the table loaded.

[upstream.md](upstream.md): Brings this template's fixes into your repo, and moves your branch on top of them, with a fetch and a rebase.
