# Grant Release Access

An admin gives the lead and backup what staging and prod need. Do it once
for each, **staging** and **prod**.

## Prerequisites

1. You are a metastore admin and a workspace admin.
2. The bucket's external location exists. Its name is **YOUR_LOCATION**.
3. The lead and backup share a group, **YOUR_LEADS**.
4. For prod, the service principal exists.

## Steps

1. Grant **CREATE CATALOG** on the metastore to the **YOUR_LEADS** group.
2. Grant **CREATE MANAGED STORAGE** on **YOUR_LOCATION** to the
   **YOUR_LEADS** group.
3. Make the folder **/Workspace/YOUR_FOLDER**, e.g. **Staging** or
   **Production**.
4. Give the **YOUR_LEADS** group **CAN_MANAGE** on the folder.
   - Check: its **Permissions** list no **users** group.
5. For prod, give the **YOUR_LEADS** group the **Service Principal User**
   role, on the service principal's **Permissions** tab.
6. Send the lead the folder's name, and for prod the service principal's
   application id.
7. End.

```
databricks grants update metastore YOUR_METASTORE_ID --json '{"changes":[{"principal":"YOUR_LEADS","add":["CREATE_CATALOG"]}]}' -p YOUR_PROFILE
databricks grants update external_location YOUR_LOCATION --json '{"changes":[{"principal":"YOUR_LEADS","add":["CREATE_MANAGED_STORAGE"]}]}' -p YOUR_PROFILE
databricks workspace mkdirs /Workspace/YOUR_FOLDER -p YOUR_PROFILE
databricks workspace get-status /Workspace/YOUR_FOLDER -o json -p YOUR_PROFILE
databricks workspace update-permissions directories YOUR_FOLDER_ID --json '{"access_control_list":[{"group_name":"YOUR_LEADS","permission_level":"CAN_MANAGE"}]}' -p YOUR_PROFILE
```

**YOUR_METASTORE_ID** comes from `databricks metastores current`.
**YOUR_FOLDER_ID** is the **object_id** that **get-status** prints.
