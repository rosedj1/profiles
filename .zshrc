
. "$HOME/.local/bin/env"

# ── Prompt ────────────────────────────────────────────────────────────────────
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
setopt PROMPT_SUBST

# Show last 3 path segments; green user@host, blue path, yellow git branch
PROMPT='%F{green}%n@%m%f:%F{blue}%(4~|.../%3~|%~)%f%F{yellow}${vcs_info_msg_0_}%f %# '

# ── Colors ────────────────────────────────────────────────────────────────────
export CLICOLOR=1
export LSCOLORS=ExGxBxDxCxEgEdxbxgxcxd   # BSD ls (macOS default)
alias ls='ls -G'
alias ll='ls -lAhG'
alias la='ls -AG'
alias l='ls -lhG'

# ── History ───────────────────────────────────────────────────────────────────
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_DUPS       # skip consecutive duplicates
setopt HIST_IGNORE_SPACE      # don't save lines starting with a space
setopt SHARE_HISTORY          # share history across sessions
setopt HIST_VERIFY            # show expanded history before running it

# ── Navigation ────────────────────────────────────────────────────────────────
setopt AUTO_CD                # type a dir name to cd into it
setopt AUTO_PUSHD             # cd pushes old dir onto stack
setopt PUSHD_IGNORE_DUPS      # no duplicate dirs in stack
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'             # go back to previous dir
alias dirs='dirs -v'          # show dir stack with indices

# ── Completion ────────────────────────────────────────────────────────────────
autoload -Uz compinit && compinit
setopt MENU_COMPLETE          # auto-select first completion
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'   # case-insensitive tab complete

# ── Useful aliases ────────────────────────────────────────────────────────────
alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias cp='cp -iv'             # confirm overwrites, verbose
alias mv='mv -iv'
alias mkdir='mkdir -pv'       # make parents automatically
alias du='du -sh'
alias df='df -h'
alias path='echo $PATH | tr ":" "\n"'   # readable PATH
alias reload='source ~/.zshrc && echo "zshrc reloaded"'

# ── Git shortcuts ─────────────────────────────────────────────────────────────
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'

# ── Misc ──────────────────────────────────────────────────────────────────────
alias c='clear'
alias h='history 30'
alias ports='lsof -iTCP -sTCP:LISTEN -n -P'   # show open listening ports
alias myip='curl -s ifconfig.me && echo'

# make less friendlier
export LESS='-RFX'
export LESSHISTFILE=/dev/null
