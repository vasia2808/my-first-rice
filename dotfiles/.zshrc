source ~/.zsh/prompt/prompt.zsh
source ~/.zsh/zsh-history-substring-search/zsh-history-substring-search.zsh

(( $+functions[_hss_up_search_orig] )) || functions[_hss_up_search_orig]=$functions[_history-substring-search-up-search]

_history-substring-search-up-search() {
    _hss_up_search_orig

    if (( $#_history_substring_search_matches && _history_substring_search_match_index > $#_history_substring_search_matches )); then
        _history_substring_search_match_index=$#_history_substring_search_matches
        _history-substring-search-found
    fi
}

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND=(none)
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND=(none)

autoload -Uz compinit
compinit
zstyle ':completion:*' menu select

autoload -U select-word-style
select-word-style bash

setopt correct

HISTFILE=~/.zhistory
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
# setopt SHARE_HISTORY

export LS_COLORS='di=31'

alias vim='nvim'
alias ls='ls --color=auto --group-directories-first'
alias grep='grep --color=auto'
alias clear='clear && fastfetch'

bindkey '^H' backward-kill-word
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^_' undo

fastfetch

