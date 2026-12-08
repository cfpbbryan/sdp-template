← [add_empty_dataset.md](add_empty_dataset.md) | [add_table.md](add_table.md) →

# Downgrade a File

Strips a prod file to its bare shape for dev.

## A. Download a Chunk

1. Set **$d** and **$t**: the dataset and the table.
2. Log in to the AWS CLI, with the profile **YOUR_AWS_PROFILE** that can read the bucket.
3. Download the first 64 KB of one data file to **$HOME/chunks/YOUR_TABLE_chunk.bin**. It holds real data, so it stays outside the repo.

```
$d = "YOUR_DATASET"
$t = "YOUR_TABLE"
aws sso login --profile YOUR_AWS_PROFILE
mkdir $HOME/chunks
aws s3api get-object --profile YOUR_AWS_PROFILE --bucket YOUR_BUCKET --key YOUR_KEY --range bytes=0-65535 $HOME/chunks/${t}_chunk.bin
```

## B. Strip the File

1. Make the folder **datasets/YOUR_DATASET/downgraded/**, unless it's there.
2. Copy the header and the first record into **YOUR_TABLE.YOUR_EXTENSION**, in that folder. For a file with no header, copy one line.
3. Empty the values in the one record you keep, by hand or with one of the **sed** lines. Leave the quotes, commas, tags and keys.
4. Give a fake value to each field an **expect_or_fail** rule checks, e.g. a date of **1970-01-01**. The rules are in **conf/bronze_expectations/** and **conf/silver_expectations/**. An empty value there stops the pipeline.
5. Check no real value is left, and the encoding and line endings match the original.

```
mkdir datasets/$d/downgraded
head -n 2 $HOME/chunks/${t}_chunk.bin > datasets/$d/downgraded/$t.YOUR_EXTENSION

# Comma file, no quotes
sed -i '2s/[^,]\+//g' datasets/$d/downgraded/$t.YOUR_EXTENSION
# Comma file, quoted values
sed -i '2s/"[^"]*"/""/g' datasets/$d/downgraded/$t.YOUR_EXTENSION
# Pipe file
sed -i '2s/[^|]\+//g' datasets/$d/downgraded/$t.YOUR_EXTENSION
# JSON, strings to empty and numbers to null
sed -i 's/\(": *\)"[^"]*"/\1""/g; s/\(": *\)-\?[0-9.]\+/\1null/g' datasets/$d/downgraded/$t.YOUR_EXTENSION
# XML
sed -i 's/>[^<]\+</></g' datasets/$d/downgraded/$t.YOUR_EXTENSION
# Fixed width, keeps the column widths
sed -i '2s/[^ ]/ /g' datasets/$d/downgraded/$t.YOUR_EXTENSION

edit datasets/$d/downgraded/$t.YOUR_EXTENSION
```

## C. Clean Up

1. Delete the chunk.
2. Commit the file.
3. End.

```
Remove-Item $HOME/chunks/${t}_chunk.bin
git add datasets/$d/downgraded
git commit -m "${d}: downgraded $t file"
```

← [add_empty_dataset.md](add_empty_dataset.md) | [add_table.md](add_table.md) →
