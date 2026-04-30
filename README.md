# homebrew-lathe

Homebrew tap for the [lathe](https://github.com/ohmaseclaro/lathe-cli) CLI.

## Install

```bash
brew install ohmaseclaro/lathe/lathe
```

That command implicitly runs `brew tap ohmaseclaro/lathe` first (Homebrew
auto-taps on the first qualified install), so you do not need a separate `tap`
command.

If you want to track the rolling `latest` channel:

```bash
brew install --cask ohmaseclaro/lathe/lathe@latest
```

## Update

```bash
brew upgrade --cask lathe
```

lathe also checks for updates on startup and will stage a downloaded binary
to swap in on the next launch. Disable with `DISABLE_AUTOUPDATER=1`
(skip background check; staged updates still apply) or `DISABLE_UPDATES=1`
(disable everything, including `lathe update`).

## Uninstall

```bash
brew uninstall --cask lathe
```

To also delete your API keys and cached state:

```bash
brew uninstall --zap --cask lathe
```

## How casks here are updated

The casks in `Casks/` are auto-bumped on every release of
[`lathe-cli`](https://github.com/ohmaseclaro/lathe-cli). The release
workflow (which lives in the private source repo) runs
`scripts/render-cask.sh` and opens a PR to this repo with the new version +
sha256 values. After CI passes
(`brew audit --cask`), a maintainer merges the PR.

## Manual install (if the tap is unreachable)

You can always bypass Homebrew and use the curl|sh installer:

```bash
curl -fsSL https://github.com/ohmaseclaro/lathe-cli/releases/latest/download/install.sh | bash
```

## Notarization

The macOS binaries here are signed with our Apple Developer ID and notarized.
Gatekeeper checks the notarization ticket online on first launch — there's no
`stapler staple` step because bare Mach-O executables can't be stapled.

## License

The cask formulas in this repo are licensed MIT. The lathe binary itself
is distributed under the terms specified in the
[lathe-cli repo's LICENSE](https://github.com/ohmaseclaro/lathe-cli/blob/main/LICENSE).
