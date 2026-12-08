# Staging, Team

Sets up staging. The team lead does this once. Releases go out by tag:
[lead.md](../git_flows/lead.md). Staging uses a catalog prefix, e.g.
**staging_treasury**. Its state lives in a shared folder, so only the lead
or backup can change it or deploy.

> **Note:** Staging reads its own files until you set **point_to_prod** to **true**.
Then it reads prod's.

## Prerequisites

1. [setup.md](../setup.md): set up the computer and the CLI, with the
   **staging** profile.
2. An admin gives the lead access: [grant_release.md](grant_release.md).

## Steps

1. Uncomment **staging** in the team targets file. Change its
   **CHANGE_ME** lines: the lead's group, the team's group, the bucket, the
   folder, and the SQL warehouse's id if the dataset has a **genie.yml**.
2. End.

```
edit targets/targets.team.local.yml
```
