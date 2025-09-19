# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="robbyrussell"
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# consider adding zsh-autosuggestions and zsh-syntax-highlighting
plugins=(git docker python pip sudo)

source $ZSH/oh-my-zsh.sh

# User configuration

# ensure PATH/FPath stay unique
typeset -U path fpath

# completion niceities
# matcher-list makes tab-completion case-insensitive, separator-insensitive, and substring-matching.
# menu select makes multiple matches easier to pick from interactively.
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' menu select

# history configuration
# Keep everything, with timestamps + durations
setopt EXTENDED_HISTORY

# Append to history file instead of overwriting; write each cmd immediately
setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY_TIME

# When history must be trimmed, drop the oldest duplicates first (not recent ones)
setopt HIST_EXPIRE_DUPS_FIRST

# Keep whitespace noise down, but do NOT hide duplicate commands
setopt HIST_REDUCE_BLANKS
unsetopt HIST_IGNORE_DUPS
unsetopt HIST_IGNORE_ALL_DUPS

# Big history
export HISTSIZE=200000
export SAVEHIST=200000

# Nice-to-have: commands starting with a space won’t be saved (useful for ad-hoc secrets)
# setopt HIST_IGNORE_SPACE
# If you want all terminals to share history live, add setopt SHARE_HISTORY
# (handy, but it interleaves commands from other shells and can feel surprising).

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='emacs'
else
  export EDITOR='emacs'
fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# pretty print the path
path() {
  echo $PATH | sed 's/:/\n/g'
}

# aliases
alias cdw="cd $HOME/workspace"

# eza (modern ls)
if command -v eza >/dev/null; then
  alias ls='eza'
  alias ll='eza -l'                  # Long format
  alias la='eza -la'                 # Long format including hidden files
  alias lt='eza -laT'                # Tree view with hidden files
  alias lg='eza -la --git'           # Long format with Git info
  alias ltree='eza -T --level=2'     # Directory tree up to depth 2
else
  # Fallbacks so your muscle memory still works without eza
  if ls --color=auto >/dev/null 2>&1; then          # GNU ls
    alias ll='ls -l --color=auto'
    alias la='ls -la --color=auto'
    alias lt='ls -laR --color=auto'                 # rough "tree"
    alias lg='ls -la --color=auto'                  # no git info available
    alias ltree='ls -R --color=auto'
  else                                              # BSD/macOS ls
    alias ll='ls -lG'
    alias la='ls -laG'
    alias lt='ls -laRG'
    alias lg='ls -laG'
    alias ltree='ls -RG'
  fi
  # Note: don't alias `ls='eza'` here (eza isn't installed)
fi

# bat (modern cat)
command -v bat >/dev/null && {
  alias cat='bat'
  alias batn='bat --paging=never'    # No pager
  alias batf='bat --style=full'      # Show everything: line numbers, header, grid
  alias batl='bat --list-themes'     # List all available color themes
}

# support colored output
alias less='less -R'

# docker aliases
alias dps='docker ps'
alias dpsa='docker ps -a'
alias dcu='docker compose up'
alias dcd='docker compose down'
alias dcb='docker compose build'
alias dlogs='docker logs -f'
alias dexec='docker exec -it'   # Use like: dexec <container> bash

# git aliases
alias gs='git status'
alias ga='git add'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gco='git checkout'
alias gb='git branch'

# brew update alias
command -v brew >/dev/null && alias update='brew update && brew upgrade'

# VS Code & Sublime CLIs (only if installed)
[ -d "/Applications/Visual Studio Code.app" ] && export PATH="/Applications/Visual Studio Code.app/Contents/Resources/app/bin:$PATH"
[ -d "/Applications/Sublime Text.app" ] && export PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin:$PATH"

# pyenv initialization (guarded)
# https://github.com/pyenv/pyenv/#set-up-your-shell-environment-for-pyenv
command -v pyenv >/dev/null && {
  eval "$(pyenv init -)"
  command -v pyenv-virtualenv-init >/dev/null && eval "$(pyenv virtualenv-init -)"
}

# poetry configuration
# https://python-poetry.org/docs/#installing-with-the-official-installer
export PATH="$HOME/.local/bin:$PATH"

# poetry tab completions: https://python-poetry.org/docs/#oh-my-zsh
if command -v poetry >/dev/null; then
  fpath+=("$HOME/.zfunc")
  mkdir -p "$HOME/.zfunc"
  # Generate once (skip if exists); run manually to refresh: `poetry completions zsh > ~/.zfunc/_poetry`
  [ -f "$HOME/.zfunc/_poetry" ] || poetry completions zsh > "$HOME/.zfunc/_poetry"
fi

# Terraform completion via bashcompinit (guarded)
# use compinit where possible. OMZ runs compinit; use bashcompinit only for bash-style completions (like Terraform). 
autoload -U +X bashcompinit 2>/dev/null && bashcompinit
[ -x /opt/homebrew/bin/terraform ] && complete -o nospace -C /opt/homebrew/bin/terraform terraform

# OpenJDK (guarded)
# https://openjdk.org/
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
[ -d /opt/homebrew/opt/openjdk/bin ] && export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# shells into a docekr container if only one container is running
docker-shell () {
  local cids count cid
  cids=("${(@f)$(docker ps -q)}")
  count=${#cids[@]}
  if (( count == 0 )); then
    echo "No running containers." >&2
    return 1
  elif (( count == 1 )); then
    cid=$cids[1]
    echo "Connecting to container $cid..."
    docker exec -it "$cid" /bin/zsh 2>/dev/null || \
    docker exec -it "$cid" /bin/bash 2>/dev/null || \
    docker exec -it "$cid" /bin/sh
  else
    echo "Expected exactly one running container, but found $count. Aborting."
    docker ps
    return 1
  fi
}

# powerlevel10k zsh theme
# https://github.com/romkatv/powerlevel10k
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Machine-specific, untracked overrides (tokens, host-specific PATHs, etc.)
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
