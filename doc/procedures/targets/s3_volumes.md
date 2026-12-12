# Keep Volumes in S3

Puts a dataset's **raw.inbox**, **raw.files** or both in an S3 bucket.

## Prerequisites

1. The target doesn't have the dataset yet. Switching later recreates the
   volume and loses its files.
2. Each bucket is an external location in Databricks.
3. You have **CREATE EXTERNAL VOLUME** on that location.

## Steps

1. Open **targets/targets.team.local.yml**.
   - No S3 lines in your target? → Copy them from
     **doc/templates/target/targets.team.local.yml**.
2. In your target, uncomment **inbox_bucket** or **files_bucket**, and fill
   in the bucket's name.
3. In the same target, uncomment the **resources:** block.
   - Leave commented any volume you don't want.
4. Replace **YOUR_DATASET** with the dataset's name.
5. End.

```
edit targets/targets.team.local.yml
```
