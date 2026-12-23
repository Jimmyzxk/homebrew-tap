# Jimmyzxk/homebrew-tap

Homebrew Tap for [Macsoft X](https://github.com/Jimmyzxk/MacSoftX).

## Install Macsoft X

```bash
brew tap Jimmyzxk/tap
brew install --cask macsoftx
```

If Gatekeeper blocks the first launch (the app is not Apple-notarized):

```bash
xattr -dr com.apple.quarantine "/Applications/Macsoft X.app"
```
