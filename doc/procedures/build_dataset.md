# Build a Dataset

Builds a dataset with any number of tables, from the dataset template.
Each table gets bronze, silver SCD2 and a current view.

## Prerequisites

1. [setup.md](setup.md): set up the laptop and CLI.
2. [start_repo.md](start_repo.md): make your own repo from the template.
3. [targets/](targets/README.md): set up your target.

## Steps

To try a finished one instead, copy it from **examples/** into **datasets/**:

```
cp -r examples/YOUR_DATASET datasets/
```

1. [add_empty_dataset.md](build_dataset/add_empty_dataset.md): add the empty dataset.
2. [downgrade.md](build_dataset/downgrade.md), once per source file.
3. [add_table.md](build_dataset/add_table.md): add a table, once per table.
4. [deploy_and_load.md](build_dataset/deploy_and_load.md): deploy and load, once or after each table.
5. [add_gold_table.md](build_dataset/add_gold_table.md): add a SQL table built on silver.
   - No gold tables → Skip.
6. [add_file_log.md](build_dataset/add_file_log.md): log each table's latest file.
   - No log needed → Skip.
7. End.

Later tables need only [add_table.md](build_dataset/add_table.md).
