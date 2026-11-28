# mpv-app-bundle

English | [简体中文](README.zh-CN.md)

The missing app bundle for Homebrew [mpv](https://github.com/mpv-player/mpv).

# Installation

First, You need to install **mpv** on macOS. Run the following command in the terminal:

```bash
brew install mpv
```

To install **mpv.app** from local release files, put the archive and its checksum in the same directory and run:

```bash
shasum -a 256 -c mpv-app-bundle-1.0.3.tar.gz.sha256 &&
  tar -xzf mpv-app-bundle-1.0.3.tar.gz &&
  (cd mpv-app-bundle-1.0.3 && ./install.sh)
```

To use the Classic application icon from mpv 0.40.0, use the following command for the installation step inside the extracted directory:

```bash
MPV_APP_BUNDLE_ALT_ICON=classic.icns ./install.sh
```

To install v1.0.3 from GitHub, run:

```bash
curl -fsSLo install-mpv-1.0.3.sh https://raw.githubusercontent.com/xlilu/mpv-app-bundle/v1.0.3/install-raw.sh &&
  bash install-mpv-1.0.3.sh
```

Set `MPV_APP_BUNDLE_ALT_ICON` to `classic.icns` or the absolute path to a custom `.icns` file when running the downloaded installer:

```bash
curl -fsSLo install-mpv-1.0.3.sh https://raw.githubusercontent.com/xlilu/mpv-app-bundle/v1.0.3/install-raw.sh &&
  MPV_APP_BUNDLE_ALT_ICON=classic.icns bash install-mpv-1.0.3.sh
```

After installation, you can find **mpv.app** in the `/Applications` folder and use context menu items to run media files.

![mpv app bundle](mpv-app-bundle.jpg)

<img src="context-menu.png" alt="alt text" width="50%">

For [Lua](https://www.lua.org) scripts and settings for mpv, please visit
[mpv-config](https://github.com/9beach/mpv-config).

![mpv app bundle](modernx.png)
