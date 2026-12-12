# Targets

A target is a place to deploy: dev, staging or prod. Each target usually
maps to one workspace.

Targets live in the **targets/** folder. Git ignores **\*.local.\***.

- **targets.team.local.yml**: dev, staging and prod, for a team at work.
- **targets.me.local.yml**: your own catalog prefix. It goes with the team
  file.

## Steps

1. An admin gives the developers' group its grants:
   [grant_dev.md](grant_dev.md).
2. Everyone sets up dev: [dev_team.md](dev_team.md).
   - It copies the targets templates into **targets/**.
   - You fill in your **dev** lines and your prefix.
3. An admin gives the lead and backup their access:
   [grant_release.md](grant_release.md).
4. The lead sets up staging: [staging_team.md](staging_team.md).
5. The lead sets up prod: [prod_team.md](prod_team.md).
6. The lead releases: [lead.md](../git_flows/lead.md).
   - The first release has its own order:
     [first_release.md](../git_flows/first_release.md).
7. End.

Most people need only step 2. Git ignores all these settings.

To keep a dataset's inbox or files in your own S3 bucket, see
[s3_volumes.md](s3_volumes.md).

## Sharing the Team File

Only the catalog prefix differs for each person. So it sits alone in
**targets.me.local.yml**. Dev, staging and prod sit in
**targets.team.local.yml**.

A team can track the team file in git, so a clone brings the bucket, group
and warehouse settings.

1. Name it **targets.team.yml**, without **local**.
2. Keep only one team file. Git loads every file in **targets/**.
3. Keep **targets.me.local.yml** ignored.

## Development and Targets

Everyone deploys to dev side by side. Their catalogs don't conflict. The
lead tags a release and deploys it to staging, then prod.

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

Each target keeps its catalogs in **s3://some-bucket/catalogs/**. That
folder is the variable **bucket_folder**. Set it in a target to use another.

Prod gets files from the fetch job. Dev gets downgraded files. Staging reads
its own **raw.files** volume, or prod's when **point_to_prod** is true.

| Target  | Prefix            | Who              | Table data     | Procedure                            |
|---------|-------------------|------------------|----------------|--------------------------------------|
| dev     | `dev_jim_`        | each person      | Downgraded     | [dev_team.md](dev_team.md)           |
| staging | `staging_`        | the team lead    | Private/Public | [staging_team.md](staging_team.md)   |
| prod    | none              | the lead, as sp  | Private/Public | [prod_team.md](prod_team.md)         |
