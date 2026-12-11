# Keep CLI tools reachable even if plugin loading fails.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:$PATH"
case ":$PATH:" in
  *":/Applications/Codex.app/Contents/Resources:"*) ;;
  *) export PATH="$PATH:/Applications/Codex.app/Contents/Resources" ;;
esac

# Google Cloud SDK
if [ -f "$(brew --prefix)/Caskroom/gcloud-cli/latest/google-cloud-sdk/path.zsh.inc" ]; then
  source "$(brew --prefix)/Caskroom/gcloud-cli/latest/google-cloud-sdk/path.zsh.inc"
  source "$(brew --prefix)/Caskroom/gcloud-cli/latest/google-cloud-sdk/completion.zsh.inc"
fi

# Antidote + plugin bundle list
export ANTIDOTE_HOME="$HOME/.antidote"
DOTFILES_DIR="${${(%):-%x}:A:h}"
export ANTIDOTE_PLUGINS_FILE="$DOTFILES_DIR/.zsh_plugins.txt"
autoload -Uz compinit
compinit
if [[ -f "$ANTIDOTE_HOME/antidote.zsh" && -f "$ANTIDOTE_PLUGINS_FILE" ]]; then
  source "$ANTIDOTE_HOME/antidote.zsh"
  source <(antidote load "$ANTIDOTE_PLUGINS_FILE")
fi

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
elif command -v mvim >/dev/null 2>&1; then
  export EDITOR='mvim -f'
else
  export EDITOR='vim'
fi


# Final fallback in case PATH was clobbered by later scripts.
if ! command -v claude >/dev/null 2>&1 && [ -x /opt/homebrew/bin/claude ]; then
  alias claude='/opt/homebrew/bin/claude'
fi
if ! command -v codex >/dev/null 2>&1 && [ -x /opt/homebrew/bin/codex ]; then
  alias codex='/opt/homebrew/bin/codex'
fi

# Starship prompt
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Modern CLI tools
alias ls='eza --icons'
alias ll='eza -la --icons'
alias cat='bat'
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

# Other keyboard shortcuts
alias claude-mcp="open ~/Library/Application\ Support/Claude/claude_desktop_config.json"
