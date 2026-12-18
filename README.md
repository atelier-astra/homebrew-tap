# Homebrew Tap for Luster

Official Homebrew Cask tap for **[Luster](https://github.com/kevin123george/luster)** — a native macOS storage studio, Docker & local LLM pruner, app uninstaller, and live system monitor.

## Install

```bash
brew tap kevin123george/tap
brew trust kevin123george/tap
brew install --cask kevin123george/tap/luster
```

*(Ad-hoc signed: if macOS Gatekeeper prompts on first launch, run `xattr -cr /Applications/Luster.app` once.)*

## Upgrade

```bash
brew upgrade --cask luster
```

## Uninstall

```bash
brew uninstall --cask luster
# Or remove saved preferences too:
brew uninstall --zap --cask luster
```
