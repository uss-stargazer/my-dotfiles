$LINKS = @{
  "$HOME\.config\powershell" = "$HOME\Documents\PowerShell", "$HOME\Documents\WindowsPowershell"
}

# -----

if (-not ($IsWindows -or $ENV:OS -match "Windows")) {
  throw "This script should only be run on Windows!"
}

function ConvertTo-Pretty([string]$Path) {
  return $Path.Replace("$HOME", "~")
}

# Check pass
$conflicts = @()
foreach ($link in $LINKS.getEnumerator()) {
  $link.Value | ForEach-Object {
    if ((Get-Item $_ -ErrorAction SilentlyContinue).LinkType -eq "Junction") {
      [System.IO.Directory]::Delete($_)
    }
    if (Test-Path $_) {
      $conflicts += @($_)
    }
  }
}
if ($conflicts) {
  Write-Error "Link destination conflicts returned"
  return $conflicts
}

# Link pass
foreach ($link in $LINKS.getEnumerator()) {
  $link.Value | ForEach-Object {
    Write-Host "$(ConvertTo-Pretty $link.Key)  ->  $(ConvertTo-Pretty $_)"
    New-Item -Type Junction -Path $_ -Target $link.Key | Out-Null
  }
}
