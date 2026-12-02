# Shared Devenv

`devenv.nix` defines the common repo-worker toolchain. Home imports it through `/workspace/home/main/devenv/shared`; `$HOME` imports it from `/home/rona/devenv.nix`; existing repo projects reach it through `/workspace/home/main/devenv.base.nix` until they import Common directly. Each consumer owns its `devenv.lock`.

Common provides Bun, direnv, Git, GitHub CLI, jq, Nushell, ripgrep, Worktrunk, Pi (`pi`), Claude Code (`cc`), Codex (`cod`), Antigravity (`agy`) via devenv scripts, browser-cli, Canopy, Flyscrape, Linehash, Mulch (`ml`), and Seeds (`sd`). It also provides workspace `REPOS_ROOT` and the shared scripts path. Terrarium and Warren remain Home coordinator tools, and Orca (`orca-ide`) is a host install on `PATH`; project-specific tools belong in each repo's Devenv.

The installed Devenv CLI is 2.4.0. Local YAML composition works; cross-project YAML input composition is unavailable in this version. Home uses a local YAML bridge, while `$HOME` and child compatibility imports use Nix module imports.

`/workspace/common/main` is the default checkout of `github.com/RogerNavelsaker/common`; each consumer pins its own `devenv.lock`.
