# Upload Files

Sends a dataset's files to its inbox, with **tools/upload.ps1** or, for an
[S3 inbox](#s3-inbox), the AWS CLI. The router moves each file to its
table's folder in **raw.files**, and the ingest job runs.

- Dev: **-Downgraded** sends every file in **downgraded/**, see
  [downgrade.md](build_dataset/downgrade.md). Dev never gets real data.
- Free: the tool downloads the files **fetch.yml** lists, the same list the
  fetch job uses, then sends them.
- Documents: its own script makes fake PDFs, see
  **datasets/documents/upload_documents.ps1**.
- Staging and prod don't use the tool. Prod's files come from the fetch job,
  or into an [S3 inbox](#s3-inbox). Staging reads prod's **raw.files**, or
  its own.

## Steps

1. Set **$d**: the dataset.
2. Run **tools/upload.ps1** with **-Dataset YOUR_DATASET** and
   **-Target YOUR_TARGET**. On dev, add **-Downgraded**. On free, leave it off.
3. Look for the ingest job to run.
   - It should start about a minute after the last file is finished uploading.
4. Ask Genie: "Show YOUR_CATALOG.silver.YOUR_TABLE." Check: records show.
   For a downgraded file: one record, with empty values and the fake ones
   you set.
5. End.

```
$d = "YOUR_DATASET"
./tools/upload.ps1 -Dataset $d -Target dev -Downgraded
```

## S3 Inbox

For a dataset whose inbox is in S3, see
[s3_volumes.md](targets/s3_volumes.md).

1. Name the file for its table, e.g. **loan.csv**.
2. Sign in to AWS with **YOUR_AWS_PROFILE**.
   - It's **dev**, **staging** or **prod**, from your PC or Mac setup.
3. Copy the file to **s3://YOUR_INBOX_BUCKET/volumes/YOUR_CATALOG/inbox/**.
4. Look for the ingest job to run.
   - It should start about a minute after the last file is finished uploading.
5. End.

```
aws sso login --profile YOUR_AWS_PROFILE
aws s3 cp YOUR_FILE s3://YOUR_INBOX_BUCKET/volumes/YOUR_CATALOG/inbox/ --profile YOUR_AWS_PROFILE
```
