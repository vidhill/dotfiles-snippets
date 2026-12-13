# Run from the repo root (~ under yadm):
#   make -C ~ -f .config/dotfiles-tooling/Makefile format


default:
	@printf "Make targets\n\n";
	@grep '^[^#[:space:]].*:' $(firstword $(MAKEFILE_LIST))

install-aspell:
	brew update
	brew install aspell

check-aspell:
   ifeq (, $(shell which aspell))
		@$(MAKE) install-aspell
   endif

setup-aspell: check-aspell

format-bash-scripts:
	shfmt -l -w .local/bin

# Only format tracked markdown (the repo root is $HOME under yadm).
# Use `make GIT=yadm ...` when running against the yadm repo.
GIT ?= git
TOOLING = .config/dotfiles-tooling

format-md:
	$(GIT) ls-files -z '*.md' | xargs -0 npx --prefix $(TOOLING) prettier -w \
		--config $(TOOLING)/.prettierrc.json --ignore-path $(TOOLING)/.prettierignore

DOTFILES = .bash_profile .bashrc .profile .bash_alias .bash_prompt

format-dotfiles:
	shfmt -ln bash -l -w $(DOTFILES)

format: format-bash-scripts format-dotfiles format-md

