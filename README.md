# Homebrew Tap for AVC

[Homebrew](https://brew.sh) tap for [AVC — Agent View Controller](https://github.com/study8677/Agent_View_Controller-AVC), the visual layer for CLI coding agents.

## Install

The stable formula installs a prebuilt macOS binary for Apple silicon (ARM64) or Intel (x86_64). No Go toolchain is needed.

```bash
brew install study8677/tap/avc
```

(Homebrew auto-taps on first use; explicit `brew tap study8677/tap` is optional.)

To try pre-release changes instead, contributors can build from the upstream `main` branch. This optional source build uses Go as a build dependency:

```bash
brew install --HEAD study8677/tap/avc
```

## What you get

- The `avc` binary in your Homebrew prefix
- The bundled skill file at `$(brew --prefix)/share/avc/SKILL.md`, which is also available for manual installation

## Register with your coding agent

After installation, register the bundled skill with your detected coding agents:

```bash
avc install-skill
```

This copies the bundled skill into each detected agent's skills directory (Claude Code, Codex CLI, Gemini CLI and GitHub Copilot). To install manually, copy `$(brew --prefix)/share/avc/SKILL.md` to your chosen agent's skills directory instead.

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
