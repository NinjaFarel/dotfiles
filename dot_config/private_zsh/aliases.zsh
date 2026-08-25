# General Shortcuts
alias c='clear'
alias vi='nvim'
alias v='nvim'

# eza
if command -v eza &>/dev/null; then
  alias ll="eza -h --icons -l --git --time-style='long-iso' --no-user --no-permissions"
  alias la="eza -h --icons -l --git --time-style='long-iso' -a --git-repos"
  alias lt="eza -T -L=3 --icons"
fi

# XDG Wrappers
alias adb='HOME="$XDG_DATA_HOME/android" adb'
alias svn="svn --config-dir \$XDG_CONFIG_HOME/subversion"
