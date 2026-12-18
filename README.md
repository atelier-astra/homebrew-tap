# Homebrew Tap for Luster

Official Homebrew Cask tap for **[Luster](https://github.com/kevin123george/luster)** — a native macOS storage studio, Docker & local LLM pruner, app uninstaller, and live system monitor.

## Install

```bash
brew tap kevin123george/tap
brew install --cask --no-quarantine kevin123george/tap/luster
```

*(On Homebrew 5+, if prompted about trusting a third-party tap, run `brew trust kevin123george/tap` first.)*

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
