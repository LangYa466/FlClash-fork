<div align="center">

<img src="assets/images/icon.png" alt="FlClash" width="88">

# FlClash Fork

基于 ClashMeta 的多平台代理客户端，同步上游最新界面，去掉 IP 质量检测、遥测与首次进入弹窗。

[![Release](https://img.shields.io/github/v/release/LangYa466/FlClash-fork?style=flat-square&label=release)](https://github.com/LangYa466/FlClash-fork/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/LangYa466/FlClash-fork/total?style=flat-square&logo=github)](https://github.com/LangYa466/FlClash-fork/releases)
[![License](https://img.shields.io/github/license/LangYa466/FlClash-fork?style=flat-square)](LICENSE)
[![Telegram](https://img.shields.io/badge/Telegram-channel-26A5E4?style=flat-square&logo=telegram&logoColor=white)](https://t.me/langya_channel)

[下载](#下载) · [与原版的区别](#与原版的区别) · [更新日志](CHANGELOG.md) · [从源码构建](#从源码构建)

</div>

## 与原版的区别

本项目 fork 自 [chen08209/FlClash](https://github.com/chen08209/FlClash)，代码基线是上游最新的 **v0.9.5**（含其后的文档提交），
界面与上游保持一致。与上游相比，本 fork 只删减、不新增功能。下面是完整清单。

### 本 fork 删除的内容

- **IP 类型与质量检测**：删除"机房 / 住宅 / 移动 / 商业"类型标签、"质量 优 / 普通 / 风险"等级、多来源查询、详情面板和缓存，
  以及对应的第三方查询请求。出口 IP 只显示为文本，仪表盘里的出口卡片也不再有运营商和 ASN 一栏。
- **免责声明**：删除首次进入时必须同意的免责声明页面、工具页里的入口，以及 `FLCLASH_ACCEPT_DISCLAIMER` 环境变量。
- **数据收集提示与崩溃上报**：删除"数据收集"弹窗、设置里的"崩溃报告"开关，以及 Firebase Crashlytics 与 Analytics 的依赖、
  Gradle 插件、符号上传任务和 `google-services.json`。
- **第三方发布渠道**：删除 CI 里推送到 Telegram、Homebrew tap 和 F-Droid 仓库的步骤，以及 Telegram 发布脚本。
- **GitHub Pages 官网**：删除 Pages 部署工作流，不再发布官网。
- **相关测试**：删除只针对上述功能的测试，其余测试同步改掉了对应的断言。

### 本 fork 修改的内容

- **更新检测**：改为读取 [LangYa466/FlClash-fork](https://github.com/LangYa466/FlClash-fork) 的最新 Release，
  tag 形如 `v0.9.5`，版本号高于当前版本才会提示更新。
- **链接**：关于页、Issue 模板、Release 模板、徽章和构建脚本中的仓库地址改为本仓库，Telegram 频道改为
  [t.me/langya_channel](https://t.me/langya_channel)。
- **CI 发布**：打 `v*` 标签（或手动运行 Build 工作流并填写 `tag`）后，只在本仓库构建并发布 GitHub Release 与 `SHA256SUMS`。
  构建不再要求 Android 签名密钥，APK 使用 debug 签名，所以没有稳定的签名身份，覆盖安装前请确认来源。
- **mihomo 内核**：在上游固定的内核提交之上，应用 `core/patches/` 里的补丁，把内核更新到 mihomo v1.19.35，构建时由 `tool/apply_core_patches.sh` 自动应用。
- **版本号**：本 fork 自己编号（当前 `0.9.5`），与上游版本号不对应。

### 保留的部分

- WebDAV 备份与恢复保留，它只会连接你自己配置的服务器。
- 数据模型里与 IP 质量、免责声明相关的字段和数据表仍在，只是不再有任何界面或逻辑使用它们。
- 关于页里的 Clash.Meta 内核链接仍指向原作者的内核仓库，依赖与子模块地址也保持原样。

## 功能

- **一个应用覆盖 Android、Windows、macOS 和 Linux**，桌面端同时提供 x64 与 ARM64 版本。
- **mihomo（Clash.Meta）内核**：规则分流、代理组、延迟测试、系统代理与 TUN 模式。
- **配置管理**：通过订阅链接或文件导入配置，内置编辑器，支持覆写脚本以及自定义规则、代理和代理组。
- **实时查看**连接、请求、DNS 查询和日志。
- **Material You 设计**：支持动态取色、浅色与深色主题，布局随屏幕从手机到桌面自适应。
- **备份与恢复**：通过 WebDAV 或本地文件。
- **平台细节**：Android 上有快捷设置磁贴、分应用代理和 Android TV 支持；桌面端有托盘菜单和全局快捷键。
- **开源无广告**，以 GPL-3.0 协议发布。

## 下载

从 [GitHub Releases](https://github.com/LangYa466/FlClash-fork/releases/latest) 获取最新版本。

| 平台 | 安装包 | 说明 |
| --- | --- | --- |
| Android | `arm64-v8a`、`armeabi-v7a`、`x86_64` 三种 APK | 绝大多数手机选 `arm64-v8a`。 |
| Windows 10 及以上 | 安装版（`.exe`）或便携版（`.zip`），分 x64 与 ARM64 | 骁龙等 ARM 架构笔记本选 ARM64。 |
| macOS 12 及以上 | Apple Silicon 与 Intel 两种 DMG | |
| Linux | `.deb`、`.rpm` 和 AppImage，分 x64 与 ARM64 | 托盘依赖见下方说明。 |

**Linux 托盘图标**

`.deb` 安装包会自动安装所需依赖。使用 AppImage 或 `.rpm` 时，需要先安装 AyatanaAppIndicator 库，托盘图标才能显示：

```bash
sudo apt-get install libayatana-appindicator3-1   # Debian 与 Ubuntu
sudo dnf install libayatana-appindicator-gtk3     # Fedora
```

## 使用

**通过链接导入配置。** 打开下面格式的链接，即可把订阅导入 FlClash。`clashmeta://` 和 `flclash://` 开头的链接同样可用。

```text
clash://install-config?url=<经过 URL 编码的订阅链接>
```

**Android 自动化。** Tasker、MacroDroid 等应用可以用下面的 Action 启动 Activity，从而启动、停止或切换代理：

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

在电脑上也可以通过 adb 触发：

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## 从源码构建

需要 [Flutter](https://docs.flutter.dev/get-started/install) 3.50、[Go](https://go.dev/dl/) 1.27，
以及通过 rustup 安装的 [Rust](https://rustup.rs/)。桌面端需要在对应系统上构建，Android 在任意系统上都能构建。

```bash
git clone --recursive https://github.com/LangYa466/FlClash-fork.git
cd FlClash-fork
flutter pub get
dart setup.dart android   # 或 windows、macos、linux
```

安装包输出到 `dist/`。Go 内核和 Rust 库会在 Flutter 构建过程中一并编译。

| 平台 | 额外依赖 |
| --- | --- |
| Android | 带 NDK 的 Android SDK。加上 `--arch arm64` 可以只构建单个 ABI。 |
| Windows | 编译内核用的 GCC（MinGW-w64），以及打包安装程序用的 [Inno Setup](https://jrsoftware.org/isinfo.php) 6。 |
| macOS | Xcode 与 Node.js。脚本会通过 npm 安装 `appdmg`。 |
| Linux | Debian 或 Ubuntu。脚本会用 apt 安装构建所需的软件包，并下载 `appimagetool`。 |

其余选项可以运行 `dart setup.dart --help` 查看，例如用 `--targets` 只构建部分安装包格式。

## 支持

给仓库点一个 Star 是支持项目最简单的方式。问题讨论和更新通知请关注 [Telegram 频道](https://t.me/langya_channel)，
Bug 与功能建议请提交到 [GitHub Issues](https://github.com/LangYa466/FlClash-fork/issues)。

## 许可证

本项目以 [GPL-3.0 协议](LICENSE)发布，原始版权属于 [chen08209/FlClash](https://github.com/chen08209/FlClash)。
