# decode_and_read.ps1 - bridge for /docket: turn a downloaded Google Drive
# Mastersheet into the read_tracker dump.
#
# The canonical Aston Client Mastersheet lives on Google Drive. Claude pulls it
# with the Drive connector's download_file_content tool, which returns the file
# as base64 inside a JSON envelope and, because the workbook is large, saves that
# JSON to a tool-results .txt file. This script takes that .txt, decodes the
# base64 to a local .xlsx, stamps it with the real Drive save time so the
# staleness check stays honest, then hands off to read_tracker.ps1.

param(
  [Parameter(Mandatory = $true)]
  [string]$JsonPath,
  # RFC3339 modifiedTime from the Drive search_files result, e.g.
  # 2026-05-20T21:02:55.593Z. Optional: when omitted the decoded file keeps the
  # current time and the staleness check reads as "just now".
  [string]$DriveModified
)

if (-not (Test-Path $JsonPath)) {
  Write-Output "ERROR: mastersheet download not found at $JsonPath"
  exit 1
}

try {
  $json  = Get-Content -Raw -ErrorAction Stop $JsonPath | ConvertFrom-Json -ErrorAction Stop
  $bytes = [System.Convert]::FromBase64String($json.content)
}
catch {
  Write-Output ("ERROR: mastersheet download unreadable (" + $_.Exception.Message + ")")
  exit 1
}

$out = Join-Path $env:TEMP 'AstonMastersheet_Drive.xlsx'
[System.IO.File]::WriteAllBytes($out, $bytes)

if ($DriveModified) {
  try {
    $f = Get-Item $out
    $f.LastWriteTimeUtc = [datetime]::Parse(
      $DriveModified,
      [System.Globalization.CultureInfo]::InvariantCulture,
      [System.Globalization.DateTimeStyles]::AdjustToUniversal)
  }
  catch { }   # a bad timestamp must not break the read; the file keeps "now"
}

& "$PSScriptRoot\read_tracker.ps1" -Path $out
