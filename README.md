# Homebrew Tap for AVC

[Homebrew](https://brew.sh) tap for [AVC — Agent View Controller](https://github.com/study8677/Agent_View_Controller-AVC), the visual layer for CLI coding agents.

## Install

```bash
brew install study8677/tap/avc
```

(Homebrew auto-taps on first use; explicit `brew tap study8677/tap` is optional.)

## What you get

- The `avc` binary in your Homebrew prefix
- The skill file at `$(brew --prefix)/share/avc/SKILL.md` — copy it into your agent's skills directory (see `brew info avc` for one-line copy commands)

## Update

```bash
brew update && brew upgrade avc
```

## Uninstall

```bash
brew uninstall avc
brew untap study8677/tap
```

## License

The formula is MIT. AVC itself is [Apache 2.0](https://github.com/study8677/Agent_View_Controller-AVC/blob/main/LICENSE).
