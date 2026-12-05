#!/bin/bash

# Various vars used by other programs
export EDITOR="nvim"
export TERMINAL="kitty"
export BROWSER="qutebrowser"
export READER="zathura"

ps1_user="\[\e[36m\]\u\[\e[m\]"
ps1_host="\[\e[35m\]\h\[\e[m\]"
ps1_path="\[\e[34m\]\w\[\e[m\]"
ps1="$ps1_user@$ps1_host:$ps1_path# "
export PS1="$ps1"

# History
export PROMPT_COMMAND='history -a; printf "\033]0;%s@%s:%s\007" "${USER}" "${HOSTNAME%%.*}" "${PWD/#$HOME/\~}"'
export HISTCONTROL=ignoreboth
export HISTIGNORE="ls:cd:es:hs:history:dot:ddy"
shopt -s histappend # append to the Bash history file, rather than overwriting it
shopt -s cmdhist # store multiline commands in one history entry

# FZF
export FZF_DEFAULT_OPTS="--layout=reverse --bind=tab:toggle-down,btab:toggle-up,change:top+select-all"
read -d '' FZF_DEFAULT_OPTS << EOF
--layout=reverse
--bind=tab:toggle-down,btab:toggle-up,change:top+deselect-all,ctrl-a:select-all
EOF
[ -f ~/.fzf.bash ] && source ~/.fzf.bash

# Adds `~/.scripts` and all subdirectories to $PATH
export PATH="$(du "$HOME/.scripts/" | cut -f2 | tr '\n' ':' | sed 's/:*$//'):$PATH"

# Adds `~/.local/bin` to path
export PATH="$HOME/.local/bin:$PATH"

# go env
export GOPATH="$HOME/code/go"
export GOBIN="$GOPATH/bin"
export PATH="$PATH:$GOBIN"

# nvm env
export NVM_DIR="$HOME/.nvm"
export NODE_VERSION=v26.12.0
export NODE_DIR="$NVM_DIR/versions/node/$NODE_VERSION"
export NODE_PATH="$NODE_DIR/lib/node_modules"
export PATH="$NODE_DIR/bin:$PATH"

# pyenv env
export PATH="$HOME/.pyenv/bin:$PATH"
export PYENV_ROOT="$HOME/.pyenv"
export PYENV_VERSION="3.14.6"

# env
export TEST_ENV="richard_local_test"

# nvm
export PATH=$PATH:$HOME/.nvm/bin

# neovim
export PATH=$PATH:$HOME/nvim-macos-arm64/bin

# Aliases, Functions
for file in ~/.{aliases,functions}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;

# Shortcuts sourcing
source ~/.fs_shortcuts_alias

# Bash completion sourcing
for file in ~/.completion/*; do
  [ -f "$file" ] && . "$file"
done;
unset file;

# Case-insensitive globbing (used in pathname expansion)
shopt -s nocaseglob;

# Autocorrect typos in path names when using `cd`
shopt -s cdspell;

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/home/richard/google-cloud-sdk/path.bash.inc' ]; then . '/home/richard/google-cloud-sdk/path.bash.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/home/richard/google-cloud-sdk/completion.bash.inc' ]; then . '/home/richard/google-cloud-sdk/completion.bash.inc'; fi

# emscripten
export PATH=$PATH:/home/richard/code/emsdk
export PATH=$PATH:/home/richard/code/emsdk/upstream/emscripten
export EMSDK=/home/richard/code/emsdk
export EMSDK_NODE=/home/richard/code/emsdk/node/24.19.0_64bit/bin/node
