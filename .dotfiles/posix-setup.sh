#!/bin/sh

DOTFILES="$HOME/.dotfiles"
REPO='uss-stargazer/my-dotfiles'
GITHUB_REPO="git@github.com:$REPO.git"

if ! command -v git >/dev/null 2>&1; then
  echo 'Cannot find git' >&2
  exit 1
fi

git clone --bare "$GITHUB_REPO" "$DOTFILES"
alias dotfiles='git --git-dir="$DOTFILES" --work-tree="$HOME"'
dotfiles checkout -f
dotfiles config --local status.showUntrackedFiles no
