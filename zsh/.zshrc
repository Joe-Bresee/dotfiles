# ~/dotfiles/zsh/.zshrc

# Zinit plugin manager
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d "$ZINIT_HOME" ] && mkdir -p "$(dirname "$ZINIT_HOME")"
[ ! -d "$ZINIT_HOME/.git" ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light Aloxaf/fzf-tab

# ensure up/down history behaves nice
bindkey '^[[A' up-line-or-search
bindkey '^[[B' down-line-or-search

# Command-line text styling (Everforest Dark Soft)
typeset -gA ZSH_HIGHLIGHT_STYLES
# added for diffview/gh/gh-dash/enhance
ZSH_HIGHLIGHT_STYLES[default]='fg=#859289,dim'
ZSH_HIGHLIGHT_STYLES[command]='fg=#A7C080,bold'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#E67E80,dim'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#D699B6,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#7FBBB3'OS
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#7FBBB3'
ZSH_HIGHLIGHT_STYLES[function]='fg=#7FBBB3'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#7A8478,dim'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#DBBC7F'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#DBBC7F'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#DBBC7F'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#E67E80'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#E69875'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#E69875'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#83C092'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#83C092'


# aliases
alias apps="tuis"
alias spc="spacelist"
quitapp() {
    if [[ -z "$1" ]]; then
        print "Usage: quitapp <appname>"
        return 2
    fi
    osascript -e "tell application \"$1\" to quit"
}

# nix-darwin
alias renix="sudo darwin-rebuild switch --flake ~/dotfiles/nix-darwin#Joes-MacBook-Pro"
alias zshrc="code ~/dotfiles/zsh/.zshrc"
alias shsrc="source ~/.zshrc"
alias nvimrc="nvim ~/dotfiles/nvim/.config/nvim"
alias cp="pbcopy"

eval "$(pay-respects zsh --alias fuck)"
alias f='__pr_main suggest'

# nav
alias ..="cd .."
alias ~="cd ~"

# ls (eza)
alias ls="eza"
alias ll="eza -lah --icons"
alias la="eza -a --icons"
alias lt="eza --tree --icons"

# QOL
alias cl="clear"
alias h="history"
alias path="echo -e ${PATH//:/\\n}"
alias ports="lsof -i -P -n | grep LISTEN"
alias vsx-save="code --list-extensions > ~/dotfiles/vscode/extensions.txt"

# git
alias s="git status"
alias a="git add"
alias c="git commit -m"
alias p="git push"
alias pul="git pull"

#grep
alias G="grep --color=auto -i"

#kubectl
alias k="kubectl"

# fzf (Everforest Dark Soft)
export FZF_DEFAULT_OPTS="\
  --color=bg+:#3A464C,bg:#333C43,spinner:#83C092,hl:#E67E80 \
  --color=fg:#D3C6AA,header:#E67E80,info:#D699B6,pointer:#A7C080 \
  --color=marker:#A7C080,fg+:#D3C6AA,prompt:#D699B6,hl+:#E67E80 \
  --color=selected-bg:#434F55,border:#4D5960,label:#9DA9A0"
source <(fzf --zsh)

# zoxide
eval "$(zoxide init zsh)"

# starship
eval "$(starship init zsh)"

# fastfetch on new terminal
if [[ -o interactive ]] && [[ -z "$FASTFETCH_SHOWN" ]]; then
    fastfetch
    export FASTFETCH_SHOWN=1
fi

autoload -Uz add-zsh-hook
add-zsh-hook precmd transient-prompt-precmd

TRANSIENT_PROMPT="${PROMPT// prompt / prompt --profile transient }"

function transient-prompt-precmd {
    # Fix ctrl+c behavior
    TRAPINT() {
        zle 2>/dev/null && transient-prompt
        return $(( 128 + $1 ))
    }

    # Save transient prompt
    SAVED_PROMPT="$(eval "printf '%s' \"${TRANSIENT_PROMPT}\"")"
}

autoload -Uz add-zle-hook-widget
add-zle-hook-widget zle-line-finish transient-prompt

function transient-prompt() {
    # Clear RPROMPT so right prompt only shows on the current (active) line
    PROMPT="$SAVED_PROMPT" RPROMPT="" zle .reset-prompt
}

# Ensure lynx follows XDG base directories for configuration files
export LYNX_CFG="$HOME/.config/lynx/lynx.cfg"
export LYNX_LSS="$HOME/.config/lynx/lynx.lss"
export WWW_HOME="https://lite.duckduckgo.com/lite"

export PATH="$HOME/.local/bin:$PATH"

eval "$(atuin init zsh)"
