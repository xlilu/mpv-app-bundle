# mpv-app-bundle

[English](README.md) | 简体中文

为通过 Homebrew 安装的 mpv 添加 `mpv.app`，让你可以直接在访达中打开媒体文件。播放时使用的仍是 Homebrew 安装的 mpv。[mpv 项目主页](https://github.com/mpv-player/mpv)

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

### 从本地发布包安装

将 `mpv-app-bundle-1.0.3.tar.gz` 和 `mpv-app-bundle-1.0.3.tar.gz.sha256` 下载到同一目录。[v1.0.3 发布页](https://github.com/xlilu/mpv-app-bundle/releases/tag/v1.0.3)

在该目录中运行以下命令。校验通过后，命令会解压发布包并进入安装目录。

```bash
shasum -a 256 -c mpv-app-bundle-1.0.3.tar.gz.sha256 &&
  tar -xzf mpv-app-bundle-1.0.3.tar.gz &&
  cd mpv-app-bundle-1.0.3
```

在解压后的目录中，按所需图标选择一条命令执行。

**默认图标**

```bash
./install.sh
```

**经典图标**

```bash
MPV_APP_BUNDLE_ALT_ICON=classic.icns ./install.sh
```

两种安装方式都支持自定义图标。将经典图标命令中的 `classic.icns` 换成自己的 `.icns` 文件的绝对路径即可。路径中含有空格时，用双引号括起来。

## 使用

安装后，打开访达的“应用程序”文件夹即可找到 `mpv.app`。也可以右键点按媒体文件，在“打开方式”中选择 mpv。

![mpv 应用](mpv-app-bundle.jpg)

<img src="context-menu.png" alt="在访达的“打开方式”菜单中选择 mpv" width="50%">

## 脚本与配置

下图展示了使用额外配置的播放器界面。更多 mpv 设置和 Lua 脚本可参考 [mpv-config](https://github.com/9beach/mpv-config) 和 [Lua 官网](https://www.lua.org)。

![使用 ModernX 配置的 mpv 播放界面](modernx.png)
