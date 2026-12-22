#!/usr/bin/env bash

GPG_TTY=$(tty)
export GPG_TTY

# shellcheck source=/dev/null
if [[ -s "$HOME/.profile" ]]; then
	source "$HOME/.profile" # Load the default .profile
fi

# shellcheck source=/dev/null
if [[ -s "$HOME/.rvm/scripts/rvm" ]]; then
	source "$HOME/.rvm/scripts/rvm" # Load RVM into a shell session *as a function*
fi

# shellcheck source=/dev/null
if [[ -f "$HOME/.cargo/env" ]]; then
	. "$HOME/.cargo/env"
fi
