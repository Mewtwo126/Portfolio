# read_tracker.ps1 - read-only dump of a local Aston Client Mastersheet .xlsx for /docket.
# The canonical workbook lives on Google Drive. decode_and_read.ps1 pulls and
# decodes it, then calls this script with -Path. The default -Path is the temp
# file decode_and_read.ps1 writes, so a bare run reads the last-decoded Drive copy.
# Python and ImportExcel are absent on this machine, and Excel COM hung on this
# file, so this reads the .xlsx directly as an OpenXML zip: no Excel process, no
# exclusive lock, safe to run while the file is open. Emits the file's last-save
# timestamp first (staleness check), then ONLY the whitelisted tabs. Contractor,
# revenue, onboarding, pivot, free-text, and scratch tabs are deliberately not
# read - they must never reach an objective brief.

param(
  [string]$Path = (Join-Path $env:TEMP 'AstonMastersheet_Drive.xlsx')
)

# Only these tabs are surfaced. Everything else in the workbook is ignored.
$Whitelist = @('Client Req List', 'Daily Tracker', 'Weekly Tracker', 'Active Pipeline')

# Headers that hold Excel date serials, per whitelisted tab. Resolved by header
# text, not fixed position, so column moves in the sheet never break this.
$DateHeadersByTab = @{
  'Client Req List' = @('Req Open Date', 'Intake Meeting Date', 'Last Client Contact')
  'Daily Tracker'   = @('Date')
  'Weekly Tracker'  = @('Week Ending')
  'Active Pipeline' = @('Last Client Contact')
}
$SerialMin = 20000              # ~1954, lower sanity bound for a recruiting date
$SerialMax = 60000              # ~2064, upper sanity bound
$EpochBase = [datetime]'1899-12-30'

if (-not (Test-Path $Path)) { Write-Output "ERROR: mastersheet not found at $Path"; exit 1 }

$fi = Get-Item $Path
Write-Output ("FILE_LAST_SAVED: " + $fi.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))
Write-Output ("NOW: " + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss'))

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Get-Entry($zip, $name) {
  $e = $zip.Entries | Where-Object { $_.FullName -eq $name }
  if (-not $e) { return $null }
  $sr = New-Object System.IO.StreamReader($e.Open())
  $txt = $sr.ReadToEnd(); $sr.Close(); return $txt
}

function ColToNum($ref) {
  $col = ($ref -replace '[0-9]', '')
  $n = 0
  foreach ($ch in $col.ToCharArray()) { $n = $n * 26 + ([int][char]$ch - 64) }
  return $n
}

# Open the package read-only. A locked / mid-sync / online-only file throws here;
# report it as a hard staleness signal rather than crashing the skill.
try {
  $zip = [System.IO.Compression.ZipFile]::OpenRead($Path)
}
catch {
  Write-Output ("ERROR: mastersheet unreadable (" + $_.Exception.Message + ")")
  exit 1
}

try {
  # Shared strings table.
  $ss = @()
  $ssXml = Get-Entry $zip 'xl/sharedStrings.xml'
  if ($ssXml) {
    $x = [xml]$ssXml
    foreach ($si in $x.sst.si) {
      if ($si.t -is [string]) { $ss += $si.t }
      elseif ($si.t.'#text') { $ss += $si.t.'#text' }
      elseif ($si.r) { $ss += (($si.r | ForEach-Object { if ($_.t -is [string]) { $_.t } else { $_.t.'#text' } }) -join '') }
      else { $ss += '' }
    }
  }

  # Sheet name -> target part, via workbook.xml + rels.
  $wbXml = [xml](Get-Entry $zip 'xl/workbook.xml')
  $relsXml = [xml](Get-Entry $zip 'xl/_rels/workbook.xml.rels')
  $relMap = @{}
  foreach ($r in $relsXml.Relationships.Relationship) { $relMap[$r.Id] = $r.Target }

  foreach ($sheet in $wbXml.workbook.sheets.sheet) {
    $name = $sheet.name
    if ($Whitelist -notcontains $name) { continue }   # skip non-whitelisted before the expensive parse

    $rid = $sheet.id
    if (-not $rid) { $rid = $sheet.'r:id' }
    $target = $relMap[$rid]
    if ($target -notmatch '^xl/') { $target = 'xl/' + $target }

    Write-Output ("==== SHEET: " + $name + " ====")
    $shXml = [xml](Get-Entry $zip $target)

    # Resolve date-serial columns by header text on row 1 (durable vs column moves).
    # Date headers are per-tab: Client Req List has its three, Weekly Tracker has
    # Week Ending. A tab with no mapped date headers gets no normalization.
    $dateHeaders = $DateHeadersByTab[$name]
    $dateColNums = @()
    if ($dateHeaders) {
      $hdrRow = $shXml.worksheet.sheetData.row | Select-Object -First 1
      if ($hdrRow) {
        foreach ($hc in $hdrRow.c) {
          $hv = $null
          if ($hc.t -eq 's') { $hi = [int]$hc.v; if ($hi -lt $ss.Count) { $hv = $ss[$hi] } }
          elseif ($hc.t -eq 'inlineStr') { $hv = $hc.is.t }
          else { $hv = $hc.v }
          if ($null -ne $hv -and ($dateHeaders -contains "$hv".Trim())) {
            $dateColNums += (ColToNum $hc.r)
          }
        }
      }
    }

    $rowCount = 0
    foreach ($row in $shXml.worksheet.sheetData.row) {
      $rowCount++
      if ($rowCount -gt 60) { Write-Output "...(truncated at 60 rows)"; break }
      $cells = @()
      foreach ($c in $row.c) {
        $val = $null
        if ($c.t -eq 's') { $idx = [int]$c.v; if ($idx -lt $ss.Count) { $val = $ss[$idx] } }
        elseif ($c.t -eq 'inlineStr') { $val = $c.is.t }
        elseif ($c.t -eq 'e') { $val = 'BAD_VALUE:' + $c.v }   # Excel error cell (#NUM!, #REF!, ...)
        else { $val = $c.v }

        if ($null -ne $val -and "$val".Trim() -ne '') {
          $colNum = ColToNum $c.r

          # Normalize date serials in mapped date columns (any whitelisted tab).
          if ($dateColNums -contains $colNum -and $val -notlike 'BAD_VALUE:*') {
            $num = 0.0
            if ([double]::TryParse("$val", [ref]$num)) {
              if ($num -ge $SerialMin -and $num -le $SerialMax) {
                $val = $EpochBase.AddDays([int]$num).ToString('yyyy-MM-dd')
              }
              else {
                $val = 'BAD_VALUE:' + $val   # numeric but not a plausible date (e.g. 111910)
              }
            }
            # non-numeric text (e.g. "Not Required") passes through unchanged
          }

          $cells += "[$colNum]$val"
        }
      }
      if ($cells.Count -gt 0) { Write-Output ("R$($row.r) " + ($cells -join ' | ')) }
    }
  }
}
finally {
  $zip.Dispose()
}
