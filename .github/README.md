Uses this [dotfile management
strategy](https://davidinformatico.com/dotfiles-saving-strategy/).

For setting up new machines:

```
curl -fsSL https://raw.githubusercontent.com/uss-stargazer/my-dotfiles/refs/heads/main/.dotfiles/posix-setup.sh | bash
```

or 

```
iwr -Uri "https://raw.githubusercontent.com/uss-stargazer/my-dotfiles/refs/heads/main/.dotfiles/win-setup.ps1" | iex
```
