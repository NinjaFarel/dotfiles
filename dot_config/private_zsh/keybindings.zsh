# Load terminal key definitions if present
ZKBD_FILE="$ZDOTDIR/zkbd/$TERM-${${DISPLAY:t}:-$VENDOR-$OSTYPE}"
[[ -f "$ZKBD_FILE" ]] && source "$ZKBD_FILE"

# Emacs mapping as baseline
bindkey -e

# Navigation
[[ -n ${key[Left]} ]]             && bindkey "${key[Left]}" backward-char
[[ -n ${key[Right]} ]]            && bindkey "${key[Right]}" forward-char
[[ -n ${key[Control-Left]} ]]     && bindkey "${key[Control-Left]}" backward-word
[[ -n ${key[Control-Right]} ]]    && bindkey "${key[Control-Right]}" forward-word
[[ -n ${key[Home]} ]]             && bindkey "${key[Home]}" beginning-of-line
[[ -n ${key[End]} ]]              && bindkey "${key[End]}" end-of-line

# Deletion
[[ -n ${key[Backspace]} ]]        && bindkey "${key[Backspace]}" backward-delete-char
[[ -n ${key[Delete]} ]]           && bindkey "${key[Delete]}" delete-char
[[ -n ${key[Control-Backspace]} ]] && bindkey "${key[Control-Backspace]}" backward-kill-word
[[ -n ${key[Control-Delete]} ]]   && bindkey "${key[Control-Delete]}" kill-word
bindkey '^W' backward-kill-word
bindkey '\M-\^?' backward-kill-word
bindkey '\M-\^H' backward-kill-word
bindkey '\Md' kill-word

# History search
bindkey '^P' history-search-backward
bindkey '^N' history-search-forward
[[ -n ${key[Up]} ]]               && bindkey "${key[Up]}" up-line-or-history
[[ -n ${key[Down]} ]]             && bindkey "${key[Down]}" down-line-or-history
[[ -n ${key[PageUp]} ]]           && bindkey "${key[PageUp]}" history-search-backward
[[ -n ${key[PageDown]} ]]         && bindkey "${key[PageDown]}" history-search-forward

# Completion navigation
bindkey '^I' expand-or-complete
[[ -n ${key[Shift-Tab]} ]]        && bindkey "${key[Shift-Tab]}" reverse-menu-complete