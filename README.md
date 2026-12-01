# czubaker/homebrew-tap

Homebrew tap for [Specto](https://github.com/czubaker/Specto), a native macOS app for YouTube and YouTube Music.

## Install

```bash
brew install --cask czubaker/tap/specto
```

Naming the cask in full also taps this repository and trusts the cask, so this one line is all it takes.

## Updates

Specto updates itself: it checks for a new version once a day and offers to install it (Settings → General → Updates, or Specto → Check for Updates). The cask is marked `auto_updates`, so `brew upgrade` leaves Specto to its own updater.

## First launch

Specto isn't notarized by Apple yet, so macOS would stop its first launch at "can't be verified". The cask clears the quarantine flag on the app after installing, so Specto opens right away. Install the DMG from [Specto's releases](https://github.com/czubaker/Specto/releases) instead if you'd rather keep macOS's check.

## Uninstall

```bash
brew uninstall --cask specto
```

To also remove Specto's settings, sign-in and caches:

```bash
brew uninstall --zap --cask specto
```
