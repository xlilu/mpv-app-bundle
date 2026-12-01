# mpv-app-bundle

English | [简体中文](README.zh-CN.md)

The missing app bundle for Homebrew [mpv](https://github.com/mpv-player/mpv).

## Installation

Install mpv with Homebrew first.

```bash
brew install mpv
```

### Install from GitHub

To install v1.0.3 from GitHub, run:

```bash
curl -fsSL https://raw.githubusercontent.com/xlilu/mpv-app-bundle/v1.0.3/install-raw.sh | bash
```

For the Classic icon, run the command below. You can also replace `classic.icns` with the absolute path to a custom `.icns` file.

```bash
curl -fsSL https://raw.githubusercontent.com/xlilu/mpv-app-bundle/v1.0.3/install-raw.sh | MPV_APP_BUNDLE_ALT_ICON=classic.icns bash
```

### Install from a local source archive

If macOS displays “Apple could not verify” when running the original `install.sh`, use the source archive below. It builds the launcher on your Mac. If you need Apple's Command Line Tools, run `xcode-select --install` and finish the installation first.

If you already have a checkout of `main`, run `make install` from the repository root.

Save both v1.0.3 files in the same folder. [Source archive](https://github.com/xlilu/mpv-app-bundle/releases/download/v1.0.3/mpv-app-bundle-1.0.3-source.tar.gz) · [SHA-256 checksum](https://github.com/xlilu/mpv-app-bundle/releases/download/v1.0.3/mpv-app-bundle-1.0.3-source.tar.gz.sha256)

Open Terminal in that folder and run the following commands. For the Classic icon from mpv 0.40.0, replace the last line with `MPV_APP_BUNDLE_ALT_ICON=classic.icns make install`.

```bash
shasum -a 256 -c mpv-app-bundle-1.0.3-source.tar.gz.sha256 &&
  tar -xzf mpv-app-bundle-1.0.3-source.tar.gz &&
  cd mpv-app-bundle-1.0.3-source &&
  make install
```

## Usage

After installation, you can find **mpv.app** in the `/Applications` folder and use context menu items to run media files.

![mpv app bundle](docs/images/mpv-app-bundle.jpg)

<img src="docs/images/context-menu.png" alt="alt text" width="50%">

For [Lua](https://www.lua.org) scripts and settings for mpv, please visit
[mpv-config](https://github.com/9beach/mpv-config).

![mpv app bundle](docs/images/modernx.png)
