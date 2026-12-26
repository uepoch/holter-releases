# Holter downloads

Holter is a performance monitor that remembers what a Mac or Linux machine did. This repository only holds [its builds](https://github.com/uepoch/holter-releases/releases); the source is elsewhere.

- **Releases** have versions such as 0.3.1.
- **[Nightly builds](https://github.com/uepoch/holter-releases/releases/tag/nightly)** are made from the newest commit.

## Install

**On a Mac** with Apple Silicon and macOS 15 or later, with [Homebrew](https://brew.sh):

```sh
brew tap uepoch/holter https://github.com/uepoch/holter-releases
brew install --cask uepoch/holter/holter
```

Or unpack `holter-…-macos.tar.gz` from the [newest release](https://github.com/uepoch/holter-releases/releases/latest) and drag Holter to Applications.

Holter isn't registered with Apple, so macOS blocks it the first time. Open it once, then allow it under *System Settings*, *Privacy & Security*, *Open Anyway*.

`brew uninstall --cask holter` also turns off the recorder and keeps the history, which `--zap` deletes too.

**On Ubuntu 24.04 or later** (x86-64):

```sh
curl -fLo holter.deb "$(curl -fsSL https://api.github.com/repos/uepoch/holter-releases/releases/latest | grep -o 'https://[^"]*_amd64\.deb')"
sudo apt install ./holter.deb
```

New versions then come with `sudo apt update && sudo apt upgrade`.

To record in the background, open Holter and turn it on.

## Updates

Holter finds new versions by itself. It checks the signature of each one.
