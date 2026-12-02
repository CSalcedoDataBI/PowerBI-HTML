<#
.SYNOPSIS
  Required check of this public gallery: what a PR adds must be safe to publish.

.DESCRIPTION
  Looks only at what the PR changes against -Base (the repo is public and old content is
  reviewed by the experto, not by this script):
    - forbidden files: Desktop local settings and caches, .env, keys and certificates;
    - every added line of a text file, and every text entry of a changed .zip, for
      secrets, tenant/workspace IDs and connection strings, local disk paths, e-mail
      addresses and the internal library name VEDA;
    - changed .json files parse;
    - tools/check-package.ps1 on each visual folder the PR touches.
  The legacy function name VEDAFXChangeType of the master model is allowed until
  issue #17 decides what to do with it. This script and its tests hold the patterns,
  so they are skipped: the experto reads them.

  -All scans every tracked file in full instead of a diff (local audit).

.EXAMPLE
  pwsh -NoProfile -File tools/check-gallery.ps1 -Base origin/main
#>
param(
  [string]$Base = 'origin/main',
  [switch]$All
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$self = @('tools/check-gallery.ps1', 'tests/check-gallery.Tests.ps1')
$binary = '\.(png|gif|jpe?g|webp|ico|abf|pbix|zip|pdf|mp4|woff2?|ttf)$'
$forbiddenFile = '(^|/)\.pbi/(localSettings\.json|cache\.abf)$|(^|/)\.env(\..+)?$|\.(pfx|p12|pem|key)$'
$legacyAllowed = 'VEDAFXChangeType'   # issue #17

$patterns = [ordered]@{
  'GitHub token'          = 'gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}'
  'API key'               = 'sk-(ant-)?[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{30,}|xox[abprs]-[A-Za-z0-9-]{10,}'
  'private key'           = '-----BEGIN [A-Z ]*PRIVATE KEY-----'
  'password or key value' = '(?i)\b(password|pwd|accountkey|sharedaccesskey|client_secret)\s*[=:]\s*["'']?[^\s;"'',]{4,}'
  'tenant or workspace'   = '(?i)app\.powerbi\.com/groups/|powerbi://api\.powerbi\.com|"?\b(tenantId|workspaceId|groupId|datasetId)\b"?\s*[:=]\s*"?[0-9a-f]{8}-'
  'cloud data source'     = '(?i)[a-z0-9-]+\.(database\.windows\.net|sharepoint\.com|dfs\.core\.windows\.net|blob\.core\.windows\.net|datawarehouse\.fabric\.microsoft\.com)|onmicrosoft\.com'
  'local path'            = '(?i)\b[a-z]:\\(users|mis-repo)\\|/Users/[A-Za-z0-9._-]+/|\\AppData\\'
  'e-mail address'        = '[A-Za-z0-9._%+-]+@(?!users\.noreply\.github\.com)(?!example\.com)(?!csalcedodatabi\.com)[A-Za-z0-9-]+\.[A-Za-z][A-Za-z.]+'
  'internal name VEDA'    = '\bVEDA'
}

$findings = [System.Collections.Generic.List[string]]::new()

function Test-Text([string]$where, [string]$text) {
  foreach ($k in $patterns.Keys) {
    $line = $text
    if ($k -eq 'internal name VEDA') { $line = $line -replace $legacyAllowed, '' }
    if ($line -match $patterns[$k]) { $findings.Add("FAIL $where`: $k") }
  }
}

function Test-Zip([string]$path) {
  try { $zip = [System.IO.Compression.ZipFile]::OpenRead((Resolve-Path $path)) }
  catch { $findings.Add("FAIL $path`: not a readable zip"); return }
  try {
    foreach ($e in $zip.Entries) {
      $name = $e.FullName -replace '\\', '/'
      if ($name -match $forbiddenFile) { $findings.Add("FAIL $path!$name`: forbidden file in the zip"); continue }
      if ($name -match $binary -or $e.Length -eq 0) { continue }
      $r = [System.IO.StreamReader]::new($e.Open())
      $n = 0
      while ($null -ne ($l = $r.ReadLine())) { $n++; Test-Text "$path!$name`:$n" $l }
      $r.Dispose()
    }
  } finally { $zip.Dispose() }
}

# 1 · Which files and which added lines
if ($All) {
  $files = @(git ls-files)
  $added = @{}
  foreach ($f in $files) {
    if ($f -match $binary -or $self -contains $f -or -not (Test-Path -LiteralPath $f)) { continue }
    $n = 0
    $added[$f] = @(Get-Content -LiteralPath $f | ForEach-Object { $n++; , @($n, $_) })
  }
} else {
  $files = @(git diff --name-only --diff-filter=ACMR "$Base...HEAD")
  if ($LASTEXITCODE) { Write-Error "git diff against $Base failed"; exit 2 }
  # Each added line keeps its real line number in the new file, read from the @@ hunk headers.
  $added = @{}
  $cur = $null
  $n = 0
  foreach ($l in (git diff -U0 --no-color --diff-filter=ACMR "$Base...HEAD")) {
    if ($l -match '^\+\+\+ b/(.+)$') { $cur = $Matches[1]; $added[$cur] = [System.Collections.Generic.List[object]]::new(); continue }
    if ($l -match '^\+\+\+ ') { $cur = $null; continue }
    if ($l -match '^@@ -\d+(,\d+)? \+(\d+)') { $n = [int]$Matches[2]; continue }
    if ($cur -and $l.StartsWith('+')) { $added[$cur].Add(@($n, $l.Substring(1))); $n++ }
  }
}

# 2 · Forbidden files
foreach ($f in $files) { if ($f -match $forbiddenFile) { $findings.Add("FAIL $f`: forbidden file (local settings, cache, env or key)") } }

# 3 · Added text lines
foreach ($f in $added.Keys) {
  if ($f -match $binary -or $self -contains $f) { continue }
  foreach ($pair in $added[$f]) { Test-Text "$f`:$($pair[0])" $pair[1] }
}

# 4 · Changed zips, in full
foreach ($f in $files) { if ($f -match '\.zip$' -and (Test-Path -LiteralPath $f)) { Test-Zip $f } }

# 5 · JSON parses
foreach ($f in $files) {
  if ($f -notmatch '\.json$' -or -not (Test-Path -LiteralPath $f)) { continue }
  try { Get-Content -LiteralPath $f -Raw | ConvertFrom-Json -Depth 100 | Out-Null }
  catch { $findings.Add("FAIL $f`: invalid JSON") }
}

# 6 · Package check on each touched visual folder
$folders = $files | ForEach-Object { ($_ -split '/')[0] } | Sort-Object -Unique |
  Where-Object { $_ -and (Test-Path -LiteralPath (Join-Path $_ 'pbip')) }
foreach ($d in $folders) {
  $out = & pwsh -NoProfile -File (Join-Path $PSScriptRoot 'check-package.ps1') $d 2>&1
  if ($LASTEXITCODE) { $findings.Add("FAIL $d`: check-package.ps1`n$($out -join "`n")") }
}

if ($findings.Count) {
  $findings | ForEach-Object { Write-Host $_ }
  Write-Host "$($findings.Count) finding(s). Fix them, or ask the experto if one is a false positive."
  exit 1
}
Write-Host "OK: $($files.Count) changed file(s), nothing unsafe to publish; $(@($folders).Count) package(s) checked"
exit 0
