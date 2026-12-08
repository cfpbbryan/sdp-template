# Grant Dev Access

An admin gives the developers' group the two grants a dev's first deploy
needs: to create a catalog, and to put its storage in the dev bucket. A
dev with only one of them can't deploy.

## Prerequisites

1. You are a metastore admin, or have **MANAGE** on the dev external
   location.
2. The dev bucket's external location exists. Its name is
   **YOUR_LOCATION**.
3. The developers share a group, **YOUR_GROUP**. It's the team group in
   the targets file.
4. A running SQL warehouse. With none, use the CLI [commands](#commands)
   below.

## Steps

1. Grant **CREATE CATALOG** on the metastore to **YOUR_GROUP**. Run the
   [SQL](#sql) below, or use the metastore's **Permissions** tab.
2. Grant **CREATE MANAGED STORAGE** on **YOUR_LOCATION** to
   **YOUR_GROUP**. Run the [SQL](#sql) below, or use the location's
   **Permissions** tab.
3. Show the grants. Check: the metastore lists **CREATE CATALOG** for the
   group, and the location lists **CREATE MANAGED STORAGE**.
4. Ask a dev to deploy, with [dev_team.md](dev_team.md). Check: the deploy
   makes the dev's catalog, e.g. **dev_jim_treasury**. If it fails, the
   error names the missing privilege.
5. End.

## SQL

Run these in the SQL editor.

```
GRANT CREATE CATALOG ON METASTORE TO `YOUR_GROUP`;
GRANT CREATE MANAGED STORAGE ON EXTERNAL LOCATION YOUR_LOCATION TO `YOUR_GROUP`;
SHOW GRANTS `YOUR_GROUP` ON METASTORE;
SHOW GRANTS `YOUR_GROUP` ON EXTERNAL LOCATION YOUR_LOCATION;
```

[Back to Steps](#steps)

## Commands

The same grants with the CLI, for when no SQL warehouse is running. The
privilege names use underscores. **YOUR_METASTORE_ID** comes from the first
command.

```
databricks metastores current
databricks grants update metastore YOUR_METASTORE_ID --json '{"changes":[{"principal":"YOUR_GROUP","add":["CREATE_CATALOG"]}]}'
databricks grants update external_location YOUR_LOCATION --json '{"changes":[{"principal":"YOUR_GROUP","add":["CREATE_MANAGED_STORAGE"]}]}'
databricks grants get metastore YOUR_METASTORE_ID
databricks grants get external_location YOUR_LOCATION
```
