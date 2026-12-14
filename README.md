<a href="https://empryo.com">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="screenshots/empryo-banner-light.svg">
    <img src="screenshots/empryo-banner-dark.svg" width="840" alt="BTW side chat, made for Empryo">
  </picture>
</a>

# BTW for Empryo

Ask Mito a side question without leaving your current chat in [Empryo](https://empryo.com). The answer goes in a side chat. Mito leaves one line in the original chat pointing you there.

New to Empryo? It is an AI coding harness for desktop and terminal that maps your projects, edits code by name and checks its own work. [Download it](https://empryo.com/download) or [read the docs](https://empryo.com/docs).

## Install

In Empryo, install a morph from GitHub with:

```
edheltzel/empryo-btw/btw.json
```

Or open the Morphs panel and paste this repo's [btw.json](https://github.com/edheltzel/empryo-btw/blob/master/btw.json) link.

BTW starts off. Open `/morphs` and switch on **BTW**.

## Usage

Type `/btw` followed by your question in Mito's chat.

| Ask | Side chat |
|---|---|
| `/btw Where is the config?` | Lite mode (default) |
| `/btw duck Why keep two config files?` | Talk only |

Including either `duck` or `ducky` anywhere in the question selects talk-only mode, even in `/btw What does duck mean?`.

## How it works

The morph adds one slash command. It sends your question to Mito with the prefix `btw:`. Mito opens the side chat. There is no chip or keyboard shortcut.

## Uninstall

Open `/morphs` and remove **BTW**. To keep it installed but stop using the command, switch it off instead.

## Release

Run `./publish.fish` or `./publish.sh` for the first public release. Both use the committed copy of `btw.json`, check that BTW starts off, and require the `edheltzel` GitHub login. They create the public repo, push the current commit as `master` and set it as the default branch. You need `jq`, `git` and `gh`.

Commit the reviewed files first. These scripts are only for a new repository with no `origin`. If creation succeeds but publication stops, verify that `gh api user -q .login` returns `edheltzel`, that `origin` points to `edheltzel/empryo-btw` and that HEAD is still the reviewed commit. Retry only the unfinished steps: `git push origin HEAD:master`, then `gh repo edit edheltzel/empryo-btw --default-branch master`. Never force-push over existing work.

## License

MIT. See [LICENSE](LICENSE).
