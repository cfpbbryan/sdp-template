# Prod, Team

Sets up prod. The team lead does this once. Releases go out by tag:
[lead.md](../git_flows/lead.md). Jobs and pipelines run as the service
principal, not as the lead. Prod catalogs have no prefix, e.g.
**treasury**. Its state lives in a shared folder, so only the lead or
backup can change it or deploy.

## Prerequisites

1. [setup.md](../setup.md): set up the computer and the CLI, with the
   **prod** profile.
2. An admin gives the lead access: [grant_release.md](grant_release.md).

## Steps

1. Uncomment **prod** in the team targets file. Change its **CHANGE_ME**
   lines: the service principal's application id, the lead's group, the
   team's group, the bucket, the folder, and the SQL warehouse's id if the
   dataset has a **genie.yml**.
2. End.

```
edit targets/targets.team.local.yml
```

## Data Steward

The catalog's grants live in **resources.yml**. The service principal
writes. The lead manages and reads. The team reads. Nobody else writes.

Deploys reset the catalog's grants. Grants on schemas and tables stay.

A data steward can own the catalog, and needs no CLI. After the first
deploy, an admin makes the steward the owner in the GUI. The lead keeps
**MANAGE**, so deploys still work.

The steward grants and revokes on schemas and tables, in the GUI or Ontos.
A grant on the catalog itself goes in **resources.yml**.
