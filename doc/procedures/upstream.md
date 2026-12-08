# Upstream

Brings this template's new fixes into your repo, and moves your branch on
top of them.

## Prerequisites

1. Your repo exists, with **upstream** as a remote:
   [start_repo.md](start_repo.md).

## Steps

1. Conditional: when you have uncommitted work, stash it.
2. Fetch upstream.
3. Switch to master, and rebase it onto upstream's master.
4. Switch to your branch, and rebase it onto master.
5. Conditional: when you stashed work, bring it back.
6. End.

```
# Conditional
git stash push -u -m "before rebase"

git fetch upstream
git switch master
git rebase upstream/master
git switch YOUR_BRANCH
git rebase master

# Conditional
git stash pop
```
