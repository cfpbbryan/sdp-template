#!/usr/bin/env pwsh
# Writes a dataset's file log: one view with a record per bronze table, its
# latest file's name, row count, ingest time, path and modification time.
#
#   ./tools/file_log.ps1 -Dataset YOUR_DATASET -View file_log -Comment "The latest file loaded into each table."
#
# The tables come from the bronze_table lines in conf/onboarding.yml. The tool
# also adds file_modification_time to each entry that lacks it, beside
# source_file. It writes tables/gold.<view>.sql, replacing it, so rerun it
# after you add a table. Run it from the repo's root folder.

param(
    [Parameter(Mandatory)][string]$Dataset,
    [string]$View = "file_log",
    [string]$Comment = "CHANGE_ME → what one record is, e.g. The latest file loaded into each table: its name, row count, ingest time, path and modification time."
)

$folder = "datasets/$Dataset"
$onboarding = "$folder/conf/onboarding.yml"
if (-not (Test-Path $onboarding)) { throw "No $onboarding. Run this from the repo's root folder." }
if (-not (Test-Path "$folder/tables")) { throw "No $folder/tables folder." }

# Plain line feeds, no byte order mark, as the repo's files have.
$utf8 = [System.Text.UTF8Encoding]::new($false)
# .NET resolves a relative path from the process folder, not your current one.
function Write-Lf($path, $lines) {
    $full = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($path)
    [System.IO.File]::WriteAllText($full, ($lines -join "`n") + "`n", $utf8)
}

# The tables: every uncommented bronze_table line.
$lines = @(Get-Content $onboarding)
$tables = @($lines | ForEach-Object { if ($_ -match '^\s*bronze_table:\s*"?([^"\s#]+)"?') { $Matches[1] } })
if (-not $tables) { throw "No bronze_table lines in $onboarding" }

# Add file_modification_time after each source_file line that has none.
$new = [System.Collections.Generic.List[string]]::new()
$sources = 0; $added = 0
for ($i = 0; $i -lt $lines.Count; $i++) {
    $new.Add($lines[$i])
    if ($lines[$i] -match '^(\s*)source_file: "_metadata\.file_path"\s*$') {
        $sources++
        if ($i + 1 -ge $lines.Count -or $lines[$i + 1] -notmatch 'file_modification_time') {
            $new.Add("$($Matches[1])file_modification_time: `"_metadata.file_modification_time`"")
            $added++
        }
    }
}
if ($sources -ne $tables.Count) { Write-Warning "$($tables.Count) tables but $sources source_file lines in $onboarding. A table without one has no modification time, and the view fails." }
if ($added) { Write-Lf $onboarding $new }

# One block per table: its latest file.
$block = @'
(SELECT
  regexp_extract(source_file, '[^/]+$', 0) AS file_name,
  count(*) AS row_count,
  to_timestamp(regexp_extract(source_file, '_([0-9]{8}_[0-9]{6})[.]', 1), 'yyyyMMdd_HHmmss') AS ingest_time,
  source_file AS file_path,
  max(file_modification_time) AS file_modification_time
FROM bronze.YOUR_TABLE
GROUP BY source_file
ORDER BY ingest_time DESC
LIMIT 1)
'@
$blocks = ($tables | ForEach-Object { $block.Replace("YOUR_TABLE", $_).TrimEnd() }) -join "`nUNION ALL`n"
$sqlComment = $Comment.Replace("'", "''")
$sql = @"
-- Each table's latest file: tables/gold.$View.sql, listed in the pipeline's
-- libraries. Written by tools/file_log.ps1: rerun it after adding a table.
-- No catalog here: the pipeline's catalog, so every target runs this file.
CREATE VIEW gold.$View
COMMENT 'View.

$sqlComment'
AS
$blocks
"@
$path = "$folder/tables/gold.$View.sql"
Write-Lf $path ($sql -split "`r?`n")
Write-Host "Wrote $path for $($tables.Count) tables: $($tables -join ', ')"
if ($added) { Write-Host "Added file_modification_time to $added entries in $onboarding" }
