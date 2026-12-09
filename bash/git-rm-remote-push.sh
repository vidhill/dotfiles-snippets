#!/usr/bin/env bash

if git rev-parse --git-dir >/dev/null 2>&1; then
  # we are in a git repository
  echo "In git repo"
else
  echo "Not in git repo"
  exit 0
fi

CURRENT_BRANCH=$(git branch --show-current)

# check if a remote version of the branch exists
if ! git show-ref --verify --quiet "refs/remotes/origin/$CURRENT_BRANCH"; then
  echo "Remote does not exist, do nothing"
  exit 0
fi

# verify that gh cli tool is installed
if ! command -v gh &>/dev/null; then
  echo "GitHub CLI (gh) is not installed"
  echo "Please install it: https://github.com/cli/cli#installation"
  exit 1
fi

if gh pr view &>/dev/null; then
  printf "\nThere is a PR open for the active branch, \n\n"
  echo "Deleting the remote branch will close the PR,"
  printf "This is most likely a mistake \n\n"
  echo "Bailing out..."
  echo;
  echo "Know better, force delete by running"
  echo
  echo  "git push origin -d $CURRENT_BRANCH"
  exit 0
fi

# display yes/no
read -p "Are you sure you want to delete the remote of current branch 'origin/$CURRENT_BRANCH'? y/n (yes/no) $(echo $'\n> ')" -n 1 -r
echo # (optional) move to a new line

if [[ $REPLY =~ ^[Yy]$ ]]; then
  echo "Deleting remote of 'origin/$CURRENT_BRANCH'"
  echo;
  git push --no-verify origin -d "$CURRENT_BRANCH" &&
  echo "Pushing remote 'origin/$CURRENT_BRANCH'"
  echo;
  git push
else
  echo "Selected no"
fi
