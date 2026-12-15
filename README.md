# Buvexa — Homebrew Tap

Install **Buvexa** using Homebrew on macOS and Linux.

This repository provides the official Homebrew Cask for Buvexa. All application packages are downloaded directly from the official [Buvexa GitHub Releases](https://github.com/bispitalieri/buvexa/releases).

## Requirements

- [Homebrew](https://brew.sh/) installed.
- macOS (Apple Silicon or Intel) or Linux (x86_64).
- Internet connection.

## Installation

### 1. Add the Buvexa tap

```sh
brew tap bispitalieri/tap
```

### 2. Trust the cask

Homebrew 6 and newer may require explicit trust before installing casks from third-party taps.

```sh
brew trust bispitalieri/tap
```

This authorizes Homebrew to load the Buvexa cask without granting trust to every package in the tap.

### 3. Install Buvexa

```sh
brew install --cask buvexa
```

Homebrew automatically selects the appropriate package for your platform:

| Platform | Package |
|---|---|
| macOS Apple Silicon (ARM64) | DMG |
| macOS Intel (x86_64) | DMG |
| Linux x86_64 | AppImage |

All packages are official release artifacts published in [GitHub Releases](https://github.com/bispitalieri/buvexa/releases).

## Updating

To update Homebrew's metadata and install the latest available version:

```sh
brew update
brew upgrade --cask buvexa
```

The cask is automatically maintained by a GitHub Actions workflow that:

- Checks for new stable releases every six hours.
- Supports manual execution.
- Verifies architecture-specific DMG and Linux AppImage SHA-256 checksums.
- Updates the cask version, download URLs, and checksums.
- Commits changes automatically when a newer release is available.

No manual intervention or cross-repository credentials are required by the updater. The workflow uses the public upstream GitHub Releases API and the tap repository's standard `contents: write` permission.

## Uninstallation

To uninstall Buvexa:

```sh
brew uninstall --cask buvexa
```

### macOS: Remove application data

To additionally remove Buvexa application-specific support data, caches, preferences, saved window state, WebKit data, and launch-agent plist, run:

```sh
brew zap --cask buvexa
```

**Note:** `zap` removes additional application data that would normally be preserved during a regular uninstall.

### Linux

On Linux, uninstalling the cask removes the AppImage and its Homebrew-managed desktop integration.

User data stored outside the Homebrew prefix is left untouched.

## Troubleshooting

### Untrusted tap error

If Homebrew reports:

```text
Error: Refusing to load cask bispitalieri/tap/buvexa from untrusted tap
```

Run:

```sh
brew trust --cask bispitalieri/tap/buvexa
```

Then retry the installation:

```sh
brew install --cask buvexa
```

### macOS says the app is damaged or should be moved to the Trash

Some macOS releases may block the app because the release is not signed or
notarized. If you downloaded it from the official Buvexa GitHub
Releases page and trust it, reinstall without Homebrew's quarantine attribute:

```sh
brew reinstall --cask --no-quarantine buvexa
```

If the app is already installed, you can instead remove the quarantine
attribute from that app only:

```sh
xattr -dr com.apple.quarantine "/Applications/Buvexa.app"
```

If Homebrew installed the app somewhere other than `/Applications`, replace
that path with its installed location. These commands bypass Gatekeeper's
quarantine check for this app; do not disable Gatekeeper system-wide.

### Check the installed version

```sh
brew list --cask --versions buvexa
```

### Refresh the tap

If the cask does not show the latest version:

```sh
brew update
brew upgrade --cask buvexa
```

## Issues and Support

For application bugs, feature requests, or general Buvexa support, please use the main repository:

- [Buvexa — Issues](https://github.com/bispitalieri/buvexa/issues)

For Homebrew-specific problems, such as incorrect checksums, installation failures, or cask configuration issues, please open an issue in this repository:

- [Homebrew Tap — Issues](https://github.com/bispitalieri/homebrew-tap/issues)

## License

Buvexa is distributed under the [AGPL-3.0-only license](https://github.com/bispitalieri/buvexa/blob/main/LICENSE).