# - Commands & Aliases --------------------------

function Test-Command([string]$Binary) {
  return [bool](Get-Command $Binary -ErrorAction SilentlyContinue)
}

function Start-Explorer([string]$Path = '.') {
  Start-Process $Path
}

function Get-ChildItemForce {
  Get-ChildItem -Force @args
}

function Set-FallbackAlias([string]$Name, [string]$Value) {
  if (-not (Test-Command $Name)) {
    Set-Alias $Name $Value
  }
}

function Convert-MingwPath([string]$Path) {
  $Path -replace "^/([a-zA-Z])/", "$1`:/" -replace "/", "\"
}

function Set-Environment([hashtable]$Environment, [switch]$NoPathConversion) {
  foreach ($v in $Environment.GetEnumerator()) {
    if (!$NoPathConversion -and (Test-Path $v.Value)) {
      $v.Value = Convert-Path $(Convert-MingwPath $v.Value)
    }
    Set-Item -Path "Env:$($v.Key)" -Value $v.Value
  }
}

function Invoke-DotfilesGit {
  git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" @args
}

Set-Alias l Get-AllChildItems
Set-Alias e Start-Explorer
Set-Alias clip Set-Clipboard
Set-Alias dotfiles Invoke-DotfilesGit
Set-Alias dot dotfiles
Set-Alias ffox firefox
Set-FallbackAlias curl Invoke-BasicWebRequest
Set-FallbackAlias wget Invoke-WebRequestToFile
Set-FallbackAlias zip Compress-Archive 	
Set-FallbackAlias unzip Expand-Archive

# No arg cd defaults to $HOME
if (Test-Path Alias:cd) { 
  Remove-Item alias:cd 
}
function cd([string]$Path = $HOME) {
  Set-Location $Path
}

# - Environment ---------------------------------

Set-Environment @{
  HIST     = (Get-PSReadLineOption).HistorySavePath
  SHELL    = [System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName
}
Set-Environment @{ 
  EDITOR = "nvim", "code", "vim", "notepad++", "notepad", "vi" | 
    Where-Object { Test-Command $_ } |
    Select-Object -First 1
} -NotAPath

# - PSReadLine ----------------------------------

if (Get-Module -ListAvailable -Name PSReadLine) {
  $options = @{
    EditMode = "Vi"
    BellStyle = "None"
    MaximumHistoryCount = 10000
    HistoryNoDuplicates = $true
    HistorySearchCursorMovesToEnd = $true
    AddToHistoryHandler = {
      param([string]$line)
      $sensitive = "password|asplaintext|token|key|secret"
      return ($line -notmatch $sensitive)
    }
  }
  Set-PSReadLineOption @options

  Set-PSReadLineKeyHandler -Chord "Ctrl+n" -Function NextHistory
  Set-PSReadLineKeyHandler -Chord "Ctrl+p" -Function PreviousHistory
  Set-PSReadLineKeyHandler -Key "Ctrl+f" -Function ForwardChar
  Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
  Set-PSReadLineKeyHandler -Chord 'Ctrl+Backspace' -Function BackwardKillWord
  Set-PSReadLineKeyHandler -Chord 'Ctrl+w' -Function BackwardKillWord
}
