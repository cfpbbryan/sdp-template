# Git Flows

Who does what with git, from a change to a release.

- [developer.md](developer.md): a developer branches, tests in dev, and shares the change.
- [lead.md](lead.md): the team lead merges it into master, then releases to staging and prod.
- [first_release.md](first_release.md): the first release, to staging and prod at once.

```
developer   branch → dev → push → PR or merge → master
lead        master → staging tag → staging → prod tag → prod
```

## Details

[developer.md](developer.md): Every developer does this loop. The lead sets up dev too. How it reaches master depends on how the developer cloned. If a fork, open a pull request (PR). If a direct clone, push the branch; either the lead or the developer merges it.

[lead.md](lead.md): Promotions to staging and prod are done with tags. To see the workflow, generate the diagram using [team_workflow.ps1](../../diagrams/team_workflow.ps1).

[first_release.md](first_release.md): The first release is different because staging has nothing to read until prod has files. Every later release follows lead.md.
