#!/bin/bash

# Run from the root of a git repo to enable the commit message spell check
ln -sf ~/.local/bin/commit-msg-spell-check.sh .git/hooks/commit-msg
