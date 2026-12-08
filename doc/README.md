# Doc

How to set up, build and release with this repo. Start with
[procedures/](procedures/README.md).

- [procedures/](procedures/README.md): step-by-step instructions.
- [templates/](templates/README.md): pre-made config files (fill in the blanks).
- [free/](free/README.md): practice at home on Free Edition. Not for work.
- [diagrams/](diagrams/README.md): scripts that draw the Visio diagrams, and pictures for Word.
- [glossary.md](glossary.md): list of terms with their definitions.
- [/tools/](../tools/README.md): scripts, e.g. bundle_plan.ps1, which shows what a deploy would do.
- [/AGENTS.md](../AGENTS.md): instructions for AI assistants, e.g. Genie. Ask one to add the dataset or a table.

## Folders

```
doc/
  procedures/
    setup/                     parts of setup.md: PC, Mac, CLI, Genie
    build_dataset/             parts of build_dataset.md: empty dataset, downgrade, table, deploy and load, gold table
    git_flows/                 branch, merge and release: developer, lead, first release
    targets/                   one procedure per target: dev, staging, prod; dev's grants
  free/                        practice at home on Free Edition: empty dataset, table
  diagrams/                    scripts that draw the Visio diagrams
  templates/
    dataset/                   a whole empty dataset, ready to copy
    onboarding/                one onboarding entry per style: SCD2, SCD1
    table/                     one file per table: rules, casts, view, gold table
    target/                    the targets templates
    custom_runner/             a pipeline runner for one dataset's custom Python
    pc/, mac/                  shell profile, editor and terminal settings
    genie/                     the Genie Code skill
```
