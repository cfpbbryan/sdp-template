# Targets

## Overview

A target is a place to deploy: dev, staging or prod. Each target
usually maps to one workspace.

Configure via the **targets/** folder (git ignores \*.local.\*). The
templates are in **doc/templates/target/**. Copy and customize the one(s)
you want.

- **targets.team.local.yml**: dev, staging and prod, for a team at work.
- **targets.me.local.yml**: your own dev setting, the catalog prefix. Used
  with the team file.

## Steps

1. An admin gives the developers' group its grants:
   [grant_dev.md](grant_dev.md).
2. Everyone sets up dev: [dev_team.md](dev_team.md). It copies the
   targets template into **targets/** and fills in your **dev** lines and your prefix.
3. An admin gives the lead and backup their access:
   [grant_release.md](grant_release.md).
4. The team lead sets up staging: [staging_team.md](staging_team.md).
5. The team lead sets up prod: [prod_team.md](prod_team.md).
6. The team lead releases: [lead.md](../git_flows/lead.md). The first
   release has its own order: [first_release.md](../git_flows/first_release.md).
7. End.

Most people need only step 2. All of these settings are in git-ignored files.

To keep a dataset's inbox or files in your own S3 bucket, see
[s3_volumes.md](s3_volumes.md).

## Sharing the Team File

The catalog prefix is the one setting that differs for each person. So it
sits alone in **targets.me.local.yml**, and the rest of dev, staging and
prod sit in **targets.team.local.yml**.

A team can track the team file in git, so everyone gets the bucket, group
and warehouse settings with a clone. Name it **targets.team.yml**,
without **local**, so git tracks it. Keep only one team file: git loads
every file in **targets/**. Keep **targets.me.local.yml** ignored.

## Development and Targets

Here is a basic idea of the workflow. Everyone can deploy to the dev target
side by side (notice the catalogs don't conflict). An elevated user makes
tags and deploys to the staging and prod targets. Again, notice the catalog
names.

```
(bundle name: treasury)
repo     branch/tag          target   catalog
treasury-pipelines
├─────── jim/add-fred     →  dev      dev_jim_treasury  (branch)
├─────── sue/fix-rules    →  dev      dev_sue_treasury  (branch)
├─────── bob/new-table    →  dev      dev_bob_treasury  (branch)
└─────── master                                         (branch)
         └─ staging_v0.01 →  staging  staging_treasury  (tag)
            └─ prod_v0.1  →  prod     treasury          (tag)
```

### Target Details

Dev, staging and prod keep each catalog in **s3://some-bucket/catalogs/**.
The folder is the variable **bucket_folder**; set it in a target to use another.
Prod gets files from the fetch job. Dev gets downgraded files. Staging's pipelines
read their own **raw.files** volume, or prod's when **point_to_prod** is true.

| Target  | Prefix            | Who              | Table data     | Procedure                            |
|---------|-------------------|------------------|----------------|--------------------------------------|
| dev     | `dev_jim_`        | each person      | Downgraded     | [dev_team.md](dev_team.md)           |
| staging | `staging_`        | the team lead    | Private/Public | [staging_team.md](staging_team.md)   |
| prod    | none              | the lead, as sp  | Private/Public | [prod_team.md](prod_team.md)         |
