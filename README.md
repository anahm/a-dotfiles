a-dotfiles
==========

Personal dotfiles for macOS. Covers zsh, vim, and git config.

## What's in here

| File | Purpose |
|------|---------|
| `.zshrc` | Zsh config — PATH, aliases, plugins (Antidote), modern CLI tools, Starship prompt |
| `.vimrc` | Vim config — vim-plug, NERDTree, CtrlP, syntax/style settings |
| `.gitconfig` | Git aliases, delta as pager, editor config |
| `.vim/` | Vim runtime (autoload only — plugins installed locally, not committed) |
| `.config/ghostty/config` | Ghostty terminal settings |
| `Smyck.itermcolors`, `Solarized Dark.itermcolors` | iTerm2 color schemes |

## Setup on a new machine

### 1. Clone and symlink

```bash
git clone https://github.com/anahm/a-dotfiles.git ~/Documents/Code/a-dotfiles
cd ~/Documents/Code/a-dotfiles

ln -s "$PWD/.zshrc"              ~/.zshrc
ln -s "$PWD/.vimrc"              ~/.vimrc
ln -s "$PWD/.gitconfig"          ~/.gitconfig
ln -s "$PWD/.vim"                ~/.vim
mkdir -p ~/.config/ghostty
ln -s "$PWD/.config/ghostty/config" ~/.config/ghostty/config
```

### 2. Install Homebrew packages

```bash
# Core
brew install git
brew install gh

# Git pager
brew install git-delta

# Modern CLI tools
brew install eza bat ripgrep fd zoxide fzf
brew install ruff

# Prompt
brew install starship
```

The shell config skips optional tools that are not installed. `mvim` is used
as the local editor when available; otherwise it falls back to `vim`.

### 3. Install Zsh plugin manager (Antidote)

```bash
git clone --depth=1 https://github.com/mattmc3/antidote.git ~/.antidote
```

### 4. Install vim plugins

vim-plug is included in the repo. Just run:

```bash
vim +PlugInstall +qall
```

### 5. Open a new shell

Starship, zoxide, and fzf initialize on first shell load. Nothing else needed.

## iTerm2 color schemes

Import via iTerm2 → Settings → Profiles → Colors → Color Presets → Import.
The `.itermcolors` files are in the repository root.
