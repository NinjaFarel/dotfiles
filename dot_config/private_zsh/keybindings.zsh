# Use emacs mode
bindkey -e

# Load terminfo database
zmodload zsh/terminfo

# Standard keys via terminfo
[[ -n "$terminfo[khome]" ]] && bindkey "$terminfo[khome]" beginning-of-line       # Home
[[ -n "$terminfo[kend]"  ]] && bindkey "$terminfo[kend]"  end-of-line             # End
[[ -n "$terminfo[kdch1]" ]] && bindkey "$terminfo[kdch1]" delete-char             # Delete
[[ -n "$terminfo[kpp]"   ]] && bindkey "$terminfo[kpp]"   history-search-backward # PageUp
[[ -n "$terminfo[knp]"   ]] && bindkey "$terminfo[knp]"   history-search-forward  # PageDown

# Ctrl to run on words
bindkey '^[[1;5D' backward-word      # Ctrl+Left
bindkey '^[[1;5C' forward-word       # Ctrl+Right
bindkey '^[[3;5~' kill-word          # Ctrl+Delete
bindkey '^H'      backward-kill-word # Ctrl+Backspace

# Seach history with Ctrl+P / Ctrl+N
bindkey '^P' history-search-backward
bindkey '^N' history-search-forward