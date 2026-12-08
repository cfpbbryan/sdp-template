#!/usr/bin/env pwsh
# Sends a dataset's files to its inbox, from your PC. The ingest job moves
# each file to raw files.
#
#   ./tools/upload.ps1 -Dataset YOUR_DATASET -Target free                 # downloads what fetch.yml lists
#   ./tools/upload.ps1 -Dataset YOUR_DATASET -Target dev -Downgraded      # dev: the files in downgraded/
#   ./tools/upload.ps1 -Dataset YOUR_DATASET -Target dev -Downgraded -v
#
# Prints one line per file. -v adds the downloads and the CLI's own output.
# Run it from the repo's root folder. Needs PyYAML, to read fetch.yml.

param(
    [Parameter(Mandatory)][string]$Dataset,
    [Parameter(Mandatory)][string]$Target,
    [switch]$Downgraded
)

# The bundle names the profile and catalog, as it does for the other tools.
# -Verbose is built in, because Mandatory makes this an advanced script.
$verbose = $VerbosePreference -eq 'Continue'
$folder = "datasets/$Dataset"
if (-not (Test-Path $folder)) { throw "No folder $folder. Run this from the repo's root folder." }
$config = databricks bundle validate -t $Target -o json | ConvertFrom-Json
$DatabricksProfile = $config.workspace.profile
$Catalog = $config.resources.catalogs.$Dataset.name
if (-not $Catalog) { throw "No catalog for $Dataset in target $Target" }

$inbox = "dbfs:/Volumes/$Catalog/raw/inbox"

# Fail before sending if the inbox can't be reached, e.g. a wrong profile.
$check = databricks fs ls $inbox --profile $DatabricksProfile 2>&1
if ($LASTEXITCODE -ne 0) { throw "Cannot reach $inbox (profile $DatabricksProfile): $check" }

# -Downgraded sends the downgraded files in downgraded/. Each keeps its name,
# its table's; the router adds the time stamp.
if ($Downgraded) {
    foreach ($f in Get-ChildItem "$folder/downgraded") {
        Write-Host "Uploading to $inbox/$($f.Name)"
        $out = databricks fs cp $f.FullName "$inbox/$($f.Name)" --overwrite --profile $DatabricksProfile 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Upload failed: $($f.Name): $out" }
        if ($verbose) { Write-Host $out }
    }
    if ($verbose) { Write-Host "Done." }
    exit
}

# Otherwise, download what fetch.yml lists, the same list the fetch job uses.
$py = if (Get-Command py -ErrorAction SilentlyContinue) { "py" } else { "python3" }
$json = & $py -c "import json, sys, yaml; print(json.dumps(yaml.safe_load(open(sys.argv[1], encoding='utf-8')) or []))" "$folder/fetch.yml"
if ($LASTEXITCODE -ne 0) { throw "Cannot read $folder/fetch.yml" }
$files = @($json | ConvertFrom-Json)
if (-not $files) { throw "$folder/fetch.yml lists no files" }

foreach ($f in $files) {
    if (-not "$($f.url)".StartsWith("https://")) { throw "fetch.yml: url must start with https://, in $($f.inbox_file)" }
    if (-not $f.inbox_file -or "$($f.inbox_file)".Contains("/")) { throw "fetch.yml: inbox_file is a file name only, in $($f.url)" }
    $url  = $f.url.Replace("{year}", (Get-Date).Year)
    $temp = Join-Path ([System.IO.Path]::GetTempPath()) $f.inbox_file
    if ($verbose) { Write-Host "Downloading $($f.inbox_file)" }
    # curl, not Invoke-WebRequest: some sites (e.g. FRED) reset its connection.
    if ($f.gunzip) {
        curl -sfL -o "$temp.gz" $url
        if ($LASTEXITCODE -ne 0) { throw "Download failed: $($f.inbox_file)" }
        $in   = [System.IO.File]::OpenRead("$temp.gz")
        $out  = [System.IO.File]::Create($temp)
        $gzip = [System.IO.Compression.GZipStream]::new($in, [System.IO.Compression.CompressionMode]::Decompress)
        $gzip.CopyTo($out)
        $gzip.Close(); $out.Close(); $in.Close()
        Remove-Item "$temp.gz"
    } else {
        curl -sfL -o $temp $url
        if ($LASTEXITCODE -ne 0) { throw "Download failed: $($f.inbox_file)" }
    }

    # Some sites answer with an HTML error page instead of the file.
    $head = (Get-Content $temp -TotalCount 1 -ErrorAction SilentlyContinue) -as [string]
    if ($head -match '^\s*<(!doctype html|html)') { throw "Got an HTML page, not $($f.inbox_file). See $temp" }

    Write-Host "Uploading to $inbox/$($f.inbox_file)"
    $out = databricks fs cp $temp "$inbox/$($f.inbox_file)" --overwrite --profile $DatabricksProfile 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Upload failed: $($f.inbox_file): $out" }
    if ($verbose) { Write-Host $out }
    Remove-Item $temp
}
if ($verbose) { Write-Host "Done." }
