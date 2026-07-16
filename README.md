# Homebrew Tap for GoLinks

```bash
brew tap nandyne/taps
brew install --cask golinks
```

## What it does

Installs [GoLinks](https://github.com/nandyne/golinks) — a self-hosted `go/` link shortener.

- Single binary, zero runtime dependencies
- Auto-detects Apple Silicon vs Intel
- Handles quarantine removal automatically

## Updating

After a new release, update `Casks/golinks.rb` with the new version and SHA256 hashes:

```bash
make update-cask RELEASE_VERSION=v2.1.0
```
