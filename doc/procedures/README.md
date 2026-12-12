# Procedures

Build a working dataset, start to finish. After each step, come back here.

1. [setup.md](setup.md): set up the laptop and CLI.
2. [start_repo.md](start_repo.md): make your own repo from the template.
3. [targets/](targets/README.md): set up the targets.
   - First: everyone sets up dev, see [dev_team.md](targets/dev_team.md).
   - After your dataset works on dev: the lead sets up staging, see [staging_team.md](targets/staging_team.md).
   - After staging passes: the lead sets up prod, see [prod_team.md](targets/prod_team.md).
4. [build_dataset.md](build_dataset.md): add the dataset and its first tables.
5. [git_flows/](git_flows/README.md): make changes and promote them to prod.

Then, as needed:

- [add_custom_code.md](add_custom_code.md): give a dataset its own Python.
- [add_fetch.md](add_fetch.md): fetch a table's file from a URL, on prod.
- [add_file_log.md](build_dataset/add_file_log.md): see each table's latest file.
- [add_genie.md](add_genie.md): give a dataset a Genie agent.
- [add_gold_table.md](build_dataset/add_gold_table.md): add a gold table with SQL.
- [add_rules.md](add_rules.md): add a data quality rule.
- [add_table.md](build_dataset/add_table.md): add another table.
- [deploy_and_load.md](build_dataset/deploy_and_load.md): deploy, load and check.
- [downgrade.md](build_dataset/downgrade.md): strip a prod file for dev.
- [skip_bad_file.md](skip_bad_file.md): skip a bad file.
- [troubleshooting.md](troubleshooting.md): fix common errors.
- [upload.md](upload.md): send files to the inbox.
- [upstream.md](upstream.md): get the template's new fixes.
