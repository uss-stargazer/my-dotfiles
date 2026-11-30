[Dotfile management
strategy](https://davidinformatico.com/dotfiles-saving-strategy/).

For setting up new machines:

```
git clone --bare 'git@github.com:uss-stargazer/my-dotfiles.git' "$HOME/.dotfiles"
alias dotfiles='git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
dotfiles checkout -f
dotfiles config --local status.showUntrackedFiles no
```
