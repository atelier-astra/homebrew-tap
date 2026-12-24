# Atelier Astra Homebrew Tap

> *Calm things, carefully made.*

Official Homebrew Cask tap for native macOS software by **Atelier Astra**.

## Casks

| Cask | Description | Install |
| :--- | :--- | :--- |
| **[Luster](https://atelier-astra.github.io/luster/)** | Native macOS storage studio, Docker/Podman & LLM pruner, active ports & monitor | `brew install --cask atelier-astra/tap/luster` |
| **[Cadence](https://atelier-astra.github.io/cadence/)** | Native macOS typing studio with 60fps Ghost Pace Caret and procedural mechanical switch DSP | `brew install --cask atelier-astra/tap/cadence` |
| **[NotchTicker](https://github.com/atelier-astra/notchticker)** | Native macOS stock market notch & menu bar instrument (Xetra .DE, US, pre/after-hours) | `brew install --cask atelier-astra/tap/notchticker` |

## Setup & Install

```bash
brew tap atelier-astra/tap
brew trust atelier-astra/tap
brew install --cask atelier-astra/tap/luster
brew install --cask atelier-astra/tap/cadence
brew install --cask atelier-astra/tap/notchticker
```

*(Ad-hoc signed: if macOS Gatekeeper prompts on first launch, run `xattr -cr /Applications/<App>.app` once.)*

## Upgrade

```bash
brew upgrade --cask luster cadence notchticker
```

## Uninstall

```bash
brew uninstall --cask <app>
# Or remove saved preferences too:
brew uninstall --zap --cask <app>
```
