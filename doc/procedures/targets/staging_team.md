# Staging, Team

The lead sets up staging. Releases go out by tag: [lead.md](../git_flows/lead.md).

Staging uses a catalog prefix, e.g. **staging_treasury**. Its state lives in
a folder only the lead and backup can write, so only they can change it or
deploy.

> **Note:** Staging reads its own files until you set **point_to_prod** to
> **true**. Then it reads prod's.

## Prerequisites

1. [setup.md](../setup.md): set up the laptop and CLI, with the **staging**
   profile.
2. An admin gives the lead access: [grant_release.md](grant_release.md).

## Steps

1. Uncomment **staging** in the team targets file. Change its **CHANGE_ME**
   lines:
   - The lead's group.
   - The team's group.
   - The bucket.
   - The folder.
   - The SQL warehouse's id, if the dataset has a **genie.yml**.
2. End.

```
edit targets/targets.team.local.yml
```
