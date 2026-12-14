#!/bin/sh
set -eu
cd "$(dirname "$0")"
repo=edheltzel/empryo-btw
if [ "$(gh api user -q .login)" != edheltzel ]; then
    echo 'Publishing requires the edheltzel GitHub login.' >&2
    exit 1
fi
if git remote get-url origin >/dev/null 2>&1; then
    echo 'This first-release script requires a checkout without origin.' >&2
    exit 1
fi
if ! commit=$(git rev-parse --verify -q HEAD); then
    echo 'Commit the reviewed release files first.' >&2
    exit 1
fi
if gh repo view "$repo" >/dev/null 2>&1; then
    echo "$repo already exists. See Release in README.md." >&2
    exit 1
fi
git show "$commit:btw.json" | jq -e '.enabled == false and .commands[0].name == "btw"' >/dev/null
gh repo create "$repo" --public --source=. --remote=origin --description 'BTW side chat morph for Empryo'
git push origin "$commit:refs/heads/master"
gh repo edit "$repo" --default-branch master
echo "Install line: $repo/btw.json"
