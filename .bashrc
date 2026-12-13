#!/usr/bin/env bash

# custom mkdir and cd into it
mkd() {
	mkdir -p -- "$1" &&
		cd -P -- "$1" || exit
}

# modified version of answer: https://softwarerecs.stackexchange.com/a/50273
highlight() {
	grep --color -E "$1|$"
}

# clone then cd into folder in one command
gitclone() {
	git clone "$1" && cd "$(basename "$_" .git)" || exit
}

# add autocomplete for kubectl (if it is installed)
# shellcheck source=/dev/null
if type kubectl &>/dev/null; then
	source <(kubectl completion bash) # setup autocomplete in bash
fi

# shellcheck source=/dev/null
if [ -f "$HOME/.local/bin/kube-prompt.sh" ]; then
	source "$HOME/.local/bin/kube-prompt.sh"
fi

# shellcheck source=/dev/null
if type lima &>/dev/null; then
	source <(lima nerdctl completion bash)
fi

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

# shellcheck source=/dev/null
if [ -f "$HOME/.bash_alias" ]; then
	. "$HOME/.bash_alias"
fi

# shellcheck source=/dev/null
if [ -f "$HOME/.bash_prompt" ]; then
	. "$HOME/.bash_prompt"
fi

# Better version of ctrl - r history search https://github.com/dvorka/hstr
# mac: brew install hstr
# ubuntu: sudo add-apt-repository ppa:ultradvorka/ppa && sudo apt-get update && sudo apt-get install hh
# then, all platforms: hh --show-configuration >> ~/.bashrc

# Autocomplete makefile targets
complete -W "\`grep -oE '^[a-zA-Z0-9_.-]+:([^=]|$)' ?akefile | sed 's/[^a-zA-Z0-9_.-]*$//'\`" make
