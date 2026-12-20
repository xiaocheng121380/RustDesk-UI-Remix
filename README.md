<div align="center">
  <img src="res/logo-header.svg" alt="RustDesk" height="56">
  <h1>RustDesk-UI-Remix</h1>
  <p><strong>RustDesk 桌面端与 Android 端界面重构分支</strong></p>
  <p>保留 RustDesk 的远程控制能力，重塑首页、设置与连接体验。</p>
  <p>
    <a href="#预览">预览</a> •
    <a href="#界面重构">界面重构</a> •
    <a href="#项目状态">项目状态</a> •
    <a href="#构建与运行">构建与运行</a> •
    <a href="#许可证">许可证</a> •
    <a href="#上游项目">上游项目</a>
  </p>
</div>

> **Unofficial fork notice / 非官方分支声明**
> 本项目是基于 [RustDesk](https://github.com/rustdesk/rustdesk) 的个人非官方 UI 分支，与 RustDesk 官方团队无关。远程连接协议与服务端实现沿用上游，重设计主要集中在客户端界面和交互层。

## 项目简介

**RustDesk-UI-Remix** 是一个专注于视觉与交互的 RustDesk 分支。它在不改变远程桌面核心能力的前提下，重新设计了桌面端和 Android 端的首页、设置页以及连接相关界面，让设备信息、连接入口和常用操作更清晰、更一致。

当前分支基于 RustDesk 1.5.5 的 Flutter 界面进行改造，改动集中在 `flutter/lib/desktop/`、`flutter/lib/mobile/` 与部分公共组件中。原有的 Rust 核心、远程协议和服务端兼容性保持不变。

## 预览

![RustDesk-UI-Remix 桌面端首页](image/desktop-home.png)

> 桌面端首页：重新设计的连接入口、设备信息卡片、状态提示与标签栏。截图中的设备 ID 和一次性密码已做脱敏占位处理。

## 界面重构

### 桌面端

- 重做首页的连接入口、本机设备信息（ID、一次性密码、网络状态）与最近会话区域。
- 重新组织「最近访问过 / 收藏 / 已发现 / 地址簿 / 可访问的设备」标签页与空状态。
- 设置界面改用分类标签页、统一卡片表面与弹出式设置面板。
- 增加可选强调色主题、标题栏细节优化与页面切换动效。
- 统一按钮、输入框、提示条等控件的视觉风格。

### Android 端

- 重做移动端整体外壳、首页连接卡片与「你的桌面」设备信息区域。
- 设置界面改为分组卡片布局，并加入强调色主题选择。
- 重新设计共享屏幕、聊天空状态、选项弹窗等界面。
- 统一桌面端与移动端的配色、圆角、排版和交互反馈。

### 保持不变

- 不改动 RustDesk 核心远程连接协议与服务端实现，可继续搭配 RustDesk 官方或自建 `rustdesk-server`。
- 保留原有的 ID/中继服务器配置能力，支持使用自定义服务器。
- 许可证与上游保持一致，继续使用 AGPL-3.0。

## 项目状态

本项目是个人持续迭代的界面分支，当前基于 RustDesk 1.5.5。后续会继续跟随上游更新，并逐步完善桌面端与移动端的其他页面。

- 安装包 / 构建产物：请查看本仓库的 [Releases](https://github.com/xiaocheng121380/RustDesk-UI-Remix/releases) 页面（如尚未发布，可按下方方式自行构建）。
- 问题反馈：欢迎通过 [Issues](https://github.com/xiaocheng121380/RustDesk-UI-Remix/issues) 提交界面建议或兼容性问题。

## 构建与运行

本分支主要修改 Flutter 界面，构建方式与上游一致。克隆时请一并初始化子模块：

```bash
git clone --recurse-submodules https://github.com/xiaocheng121380/RustDesk-UI-Remix.git
cd RustDesk-UI-Remix
```

开发环境、依赖安装、Windows / Android 构建参数等，请参考上游文档：

- [RustDesk 构建文档](https://rustdesk.com/docs/en/dev/build/)
- [上游 CI 工作流](https://github.com/rustdesk/rustdesk/tree/master/.github/workflows)

## 许可证

本项目沿用上游的 **GNU Affero General Public License v3.0 (AGPL-3.0)**。完整条款见 [LICENCE](LICENCE)。

分发本项目的修改版本或二进制构建时，请遵守 AGPL-3.0 关于版权声明、许可证提供和对应源码提供的要求。

## 上游项目

RustDesk-UI-Remix 基于 **RustDesk** 修改而来，感谢 RustDesk 作者及所有上游贡献者。

- **源项目（Upstream）**：<https://github.com/rustdesk/rustdesk>
- **官方客户端发布**：<https://github.com/rustdesk/rustdesk/releases>
- **官方服务端**：<https://github.com/rustdesk/rustdesk-server>
- **官方文档**：<https://rustdesk.com/docs/>

> 本项目为独立维护的非官方分支，与 RustDesk 官方无关联；RustDesk 名称及相关权益归其权利人所有。
