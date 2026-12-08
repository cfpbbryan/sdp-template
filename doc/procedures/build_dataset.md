# Build a Dataset

Builds a dataset with any number of tables, from the whole dataset template.
Each table gets bronze, silver SCD2 and a current view.

## Prerequisites

1. [setup.md](setup.md): set up the computer and CLI.
2. [start_repo.md](start_repo.md): make your own repo from the template.
3. [targets/](targets/README.md): set up your target.

## Steps

1. [add_empty_dataset.md](build_dataset/add_empty_dataset.md): add the empty dataset.
2. [downgrade.md](build_dataset/downgrade.md), once for each source data file in the dataset.
3. [add_table.md](build_dataset/add_table.md): add a table; repeat for each table.
4. [deploy_and_load.md](build_dataset/deploy_and_load.md): deploy and load the tables, once, or after each table.
5. Conditional: [add_gold_table.md](build_dataset/add_gold_table.md): when you need a SQL table built on silver.
6. Conditional: [add_file_log.md](build_dataset/add_file_log.md): when you need a log of each table's latest file.
7. End.

Later tables need only [add_table.md](build_dataset/add_table.md).
