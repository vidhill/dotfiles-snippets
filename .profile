#!/usr/bin/env bash
export PYENV_ROOT="$HOME/.pyenv"

# Auto-generated nvm install
export NVM_DIR="$HOME/.nvm"

# shellcheck source=/dev/null
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
	. "$NVM_DIR/nvm.sh" # This loads nvm
fi

# shellcheck source=/dev/null
if [[ -s "$NVM_DIR/bash_completion" ]]; then
	. "$NVM_DIR/bash_completion" # This loads nvm bash_completion
fi

# Auto-generated pyenv install
[[ -d "$PYENV_ROOT/bin" ]] && export PATH="$PYENV_ROOT/bin:$PATH"
if command -v pyenv >/dev/null 2>&1; then
	eval "$(pyenv init -)"
fi

# manually set npm global install to a local folder
export PATH="$HOME/.npm-global/bin:$PATH"
# pnpm global bin directory
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/bin:$PATH"

if [[ -f "$HOME/.bashrc" ]]; then
	export PATH="/Applications/OpenSCAD.app/Contents/MacOS/:$PATH"
fi

# shellcheck source=/dev/null
if [[ -f "$HOME/.bashrc" ]]; then
	source "$HOME/.bashrc"
fi

# shellcheck source=/dev/null
if [[ -s "$HOME/.cargo/env" ]]; then
	. "$HOME/.cargo/env"
fi

# if homebrew is installed
if [[ -x /opt/homebrew/bin/brew ]]; then
	eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
	eval "$(/usr/local/bin/brew shellenv)"
fi

# hstr history search (needs Homebrew on PATH, so keep this after the block above)
if command -v hstr >/dev/null 2>&1; then
	eval "$(hstr --show-bash-configuration)"
	# if this is interactive shell, then bind 'kill last command' to Ctrl-x k
	if [[ $- =~ .*i.* ]]; then
		bind '"\C-xk": "\C-a hstr -k \C-j"'
	fi
fi

# Machine-specific settings (RVM, Android, dotnet, project paths)
# Keep last: RVM wants to be the final PATH change
# shellcheck source=/dev/null
if [[ -s "$HOME/.profile.local" ]]; then
	source "$HOME/.profile.local"
fi
