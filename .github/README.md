# dotfiles-snippets

Just a space to store my Dotfiles and some snippets

-   [Cheatsheets](../.local/share/notes-cheatsheets/README.md)

## Formatting

### Format all

Run

```bash
$ make format-bash-scripts
```

#### Format bash scripts

Run

```bash
$ make format-bash-scripts
```

Install tool

```bash
$ brew install shfmt
```

#### Format markdown files

```bash
$ make format-md
```

### Set up spell check pre-commit hook

#### Prerequisites

The custom dictionary is tracked at `.config/git/.dict.en.pws` (placed at `~/.config/git/.dict.en.pws` by yadm).

The helper script `aspell-add-word.sh` lives in `.local/bin` (managed by yadm, make sure `~/.local/bin` is on your `PATH`).

#### Enable hook

From the root of the repo you want the spell check in:

```bash
$ setup-commit-msg-spell-hook.sh
```

This symlinks `~/.local/bin/commit-msg-spell-check.sh` to `.git/hooks/commit-msg`.

#### Aspell sample usage

```bash
$ echo "Colour, my func cats, dogs, center, centre, gray, grey" | aspell --personal=$HOME/.config/git/.dict.en.pws list
```

See: https://phrye.com/tools/git-spell-check/
