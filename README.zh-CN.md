# mpv-app-bundle

[English](README.md) | 简体中文

为 Homebrew [mpv](https://github.com/mpv-player/mpv) 提供缺失的应用程序包。

## 安装

先在 macOS 的终端中运行以下命令安装 mpv。

```bash
brew install mpv
```

然后任选以下一种方式安装 `mpv.app`。

### 从 GitHub 安装

按所需图标运行下面的一条命令，即可安装 v1.0.3。

**默认图标**

```bash
curl -fsSL https://raw.githubusercontent.com/xlilu/mpv-app-bundle/v1.0.3/install-raw.sh | bash
```

**经典图标（来自 mpv 0.40.0）**

```bash
curl -fsSL https://raw.githubusercontent.com/xlilu/mpv-app-bundle/v1.0.3/install-raw.sh | MPV_APP_BUNDLE_ALT_ICON=classic.icns bash
```

### 从本地源码包安装

如果运行旧包里的 `install.sh` 时看到“Apple 无法验证”，可以使用下面的源码包，在自己的 Mac 上编译启动器。如果尚未安装 Apple 命令行开发工具，请先运行 `xcode-select --install`，按提示完成安装。

如果已经克隆了仓库的 `main` 分支，在仓库根目录运行 `make install` 即可。

将 v1.0.3 的这两个文件下载到同一目录。[源码包](https://github.com/xlilu/mpv-app-bundle/releases/download/v1.0.3/mpv-app-bundle-1.0.3-source.tar.gz) · [SHA-256 校验文件](https://github.com/xlilu/mpv-app-bundle/releases/download/v1.0.3/mpv-app-bundle-1.0.3-source.tar.gz.sha256)

在终端进入下载文件所在的目录，运行以下命令。如需经典图标，将最后一行换成 `MPV_APP_BUNDLE_ALT_ICON=classic.icns make install`。

```bash
shasum -a 256 -c mpv-app-bundle-1.0.3-source.tar.gz.sha256 &&
  tar -xzf mpv-app-bundle-1.0.3-source.tar.gz &&
  cd mpv-app-bundle-1.0.3-source &&
  make install
```

两种安装方式都支持自定义图标。将经典图标命令中的 `classic.icns` 换成自己的 `.icns` 文件的绝对路径即可。路径中含有空格时，用双引号括起来。

## 使用

安装后，打开访达的“应用程序”文件夹即可找到 `mpv.app`。也可以右键点按媒体文件，在“打开方式”中选择 mpv。

![mpv 应用](docs/images/mpv-app-bundle.jpg)

<img src="docs/images/context-menu.png" alt="在访达的“打开方式”菜单中选择 mpv" width="50%">

## 脚本与配置

下图展示了使用额外配置的播放器界面。更多 mpv 设置和 Lua 脚本可参考 [mpv-config](https://github.com/9beach/mpv-config) 和 [Lua 官网](https://www.lua.org)。

![使用 ModernX 配置的 mpv 播放界面](docs/images/modernx.png)
