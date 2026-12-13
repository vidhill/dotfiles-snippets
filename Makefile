
default:
	@printf "Make targets\n\n";
	@grep '^[^#[:space:]].*:' Makefile

install-aspell:
	brew update
	brew install aspell

check-aspell:
   ifeq (, $(shell which aspell))
		@make install-aspell
   endif

create-local-bin:
	mkdir -p ~/bin

setup-aspell: check-aspell

install-bash-scripts: create-local-bin
	cp bash/*.sh ~/bin/
	for f in bash/*.sh; do chmod +x ~/bin/$$(basename $$f); done

format-bash-scripts:
	shfmt -l -w bash/*.sh .local/bin/*.sh

format-md:
	npx prettier -w .

DOTFILES = .bash_profile .bashrc .profile .bash_alias .bash_prompt

format-dotfiles:
	shfmt -ln bash -l -w $(DOTFILES)

format: format-bash-scripts format-dotfiles format-md

