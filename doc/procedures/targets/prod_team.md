# Prod, Team

The lead sets up prod. Releases go out by tag: [lead.md](../git_flows/lead.md).

Prod catalogs have no prefix, e.g. **treasury**. Jobs and pipelines run as the
service principal. Prod's state lives in a folder only the lead and backup can
write, so only they can change it or deploy.

## Prerequisites

1. [setup.md](../setup.md): set up the laptop and CLI, with the **prod**
   profile.
2. An admin gives the lead access: [grant_release.md](grant_release.md).

## Steps

1. Uncomment **prod** in the team targets file. Change its **CHANGE_ME**
   lines:
   - The service principal's application id.
   - The lead's group.
   - The team's group.
   - The bucket.
   - The folder.
   - The SQL warehouse's id, if the dataset has a **genie.yml**.
2. End.

```
edit targets/targets.team.local.yml
```

## Data Steward

**resources.yml** holds the catalog's grants:

- The service principal writes.
- The lead manages and reads.
- The team reads.
- Nobody else writes.

A data steward can own the catalog, with no CLI:

- After the first deploy, an admin makes the steward the owner in the GUI.
- The lead keeps **MANAGE**, so deploys still work.
- The steward grants and revokes on schemas and tables, in the GUI or Ontos.

A deploy resets catalog grants, so put them in **resources.yml**. Schema and
table grants stay.
