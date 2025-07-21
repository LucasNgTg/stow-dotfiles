# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/August/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# Set neovim as default editor
export EDITOR=nvim

path+=("$HOME/.local/bin")
export PATH

### Start of Aliases
alias ls='ls -A --color'
alias mkdir='mkdir -p'
alias vim='nvim'
alias init-regen='sudo mkinitcpio -P'
alias grub-regen='sudo grub-mkconfig -o /boot/grub/grub.cfg'
alias tar-comp='tar -czvf'
alias tar-ext='tar -xzvf'
alias cp-last='history 1 | tail -n 1 | cut -c 8- | zsh | wl-copy'

alias pacmanls='pacman -Q | fzf'
alias pacman-clo='sudo pacman -Qdtq | sudo pacman -Rns -'

alias check-cache='du -sh /var/cache/pacman/pkg .cache/yay'
alias paccache-clear='$HOME/.local/bin/paccache-clear'

# Dry-run cache - installed and uninstalled
alias paccache-d='paccache -dvk2'
alias paccache-du='paccache -duvk0'

# Apply clear - installed and uninstalled
alias paccache-r='paccache -rvk2'
alias paccache-r='paccache -ruvk0'

alias notes='cd $HOME/Documents/notes;nvim'

### End of Aliases

# Keybinds
bindkey '^[[Z' autosuggest-accept
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

function vi-yank-copy {
    zle vi-yank
   echo "$CUTBUFFER" | wl-copy
}

zle -N vi-yank-copy
bindkey -M vicmd 'y' vi-yank-copy

# Select quoted text
autoload -U select-quoted
zle -N select-quoted
for m in visual viopp; do
    for c in {a,i}{\',\",\`}; do
        bindkey -M $m $c select-quoted
    done
done

# History modifications
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls -A --color $realpath'

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit
### End of Zinit's installer chunk

### Start of zsh plugins


# Syntax highlighting
source "$HOME/.zsh/syntax-highlighting.zsh"
zinit light zsh-users/zsh-syntax-highlighting

# Completions
zinit light zsh-users/zsh-completions
autoload -U compinit && compinit

zinit cdreplay -q

# Autosuggestions
zinit light zsh-users/zsh-autosuggestions

# Fzf tab
zinit light Aloxaf/fzf-tab


### End of zsh plugins

### Start of configs


# Fzf
export FZF_DEFAULT_OPTS="
	--color=fg:#908caa,hl:#ebbcba
	--color=fg+:#e0def4,hl+:#ebbcba
	--color=border:#403d52,header:#31748f,gutter:#191724
	--color=spinner:#f6c177,info:#9ccfd8
	--color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa"

# Yazi
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

# Starship
eval "$(starship init zsh)"

type starship_zle-keymap-select >/dev/null || \
{
  echo "Load starship"
  eval "$(/usr/local/bin/starship init zsh)"
}


### End of configs
