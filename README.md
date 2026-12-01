# Amosqiang Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for open-source macOS tools by [@Amosqiang](https://github.com/Amosqiang).

## Quick Install

```bash
brew install --cask Amosqiang/tap/spacesnap
```

Or tap first, then install:

```bash
brew tap Amosqiang/tap
brew install --cask spacesnap
```

## Available Casks

| Cask | Description | Source |
| :--- | :--- | :--- |
| **`spacesnap`** | Ultra-fast, sub-1MB native macOS multi-Space workspace snapshot & window snapping engine written in Rust | [Amosqiang/spacesnap](https://github.com/Amosqiang/spacesnap) |

## Upgrade & Uninstall

```bash
# Upgrade to latest release
brew upgrade --cask spacesnap

# Uninstall app (keeps your saved workspace snapshots)
brew uninstall --cask spacesnap

# Full clean uninstall including ~/.config/spacesnap
brew uninstall --zap --cask spacesnap
```

## License

[MIT](./LICENSE)
