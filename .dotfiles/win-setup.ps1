$DotfilesDirectory = "$HOME/.dotfiles"
$Repo = 'uss-stargazer/my-dotfiles'
$GithubRepo = "git@github.com:$Repo.git"

if (-not (Get-Command 'git' -ErrorAction SilentlyContinue)) {
  throw 'Cannot find git'
}

function Setup-Dotfiles {
  function Invoke-DotfilesGit {
    git --git-dir="$DotfilesDirectory" --work-tree="$HOME" @args
  }

  git clone --bare "$GithubRepo" "$DotfilesDirectory"
  Invoke-DotfilesGit checkout -f
  Invoke-DotfilesGit config --local status.showUntrackedFiles no
}

Write-Host "Cloning and checking out '$Repo'"
Setup-Dotfiles

Write-Host "Linking Windows config dirs"
& "$HOME/.dotfiles/win-link.ps1"
