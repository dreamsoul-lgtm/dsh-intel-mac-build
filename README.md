<div align="center">

# DeepSeek Harness Desktop · Intel Mac 构建版

**为 Intel Mac 持续提供最新、可直接安装的 DeepSeek Harness 桌面端（x64 / 未签名）**

[![Build & Release](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/workflows/release.yml/badge.svg)](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/workflows/release.yml)
[![Latest Release](https://img.shields.io/github/v/release/dreamsoul-lgtm/dsh-intel-mac-build?display_name=tag&sort=semver)](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)
[![Platform](https://img.shields.io/badge/platform-macOS%20x64-000000?logo=apple&logoColor=white)](#系统要求)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

[下载最新版](#下载) · [安装教程](docs/INSTALL.md) · [构建说明](docs/BUILD.md) · [更新日志](CHANGELOG.md)

[简体中文](README.md) · [English](README.en.md) · [Русский](README.ru.md) · [Français](README.fr.md) · [Español](README.es.md)

</div>

> [!IMPORTANT]
> 这是**非官方社区构建**，源码来自 [deepseek-ai/deepseek-harness](https://github.com/deepseek-ai/deepseek-harness)（MIT 协议）。
> 安装包**未经过 Developer ID 签名与 Apple 公证**，首次打开需要在“系统设置 → 隐私与安全性”中放行，详见[安装教程](docs/INSTALL.md)。

---

## 项目简介

DeepSeek Harness Desktop（DSH）官方目前只为 **Apple Silicon** 发布桌面安装包，官网下载页也只提供 `macos-arm64`；官方 CDN 上残留的 Intel x64 DMG 停留在 2026 年 10 月，版本过旧，插件与运行时生态无法跟上最新上游。

本项目基于官方 **MIT 开源源码** 中现成的 `mac-x64` 构建目标，由 GitHub Actions 在 Intel macOS runner 上构建未签名的 x64 DMG，并**持续跟随上游发布新版本**：

- 🍎 **原生 Intel x64**：不是转译，直接产出 `x86_64` 应用；
- 📦 **完整插件生态**：与官方桌面端同源同版本编译，内置插件体系与模型配置；
- 🔄 **持续更新**：定时检测上游最新发布，自动构建并发布新版本；
- 🛠️ **过程透明**：构建工作流、脚本、校验值全部公开，可自行复现或审阅；
- 🆓 **免费下载**：直接在本仓库 Releases 下载 DMG。

## 下载

前往 **[Releases · 最新版本](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)** 下载：

| 文件 | 说明 |
|---|---|
| `deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg` | Intel Mac 安装镜像（296.57 MB） |
| `SHA256SUMS.txt` | 安装包 SHA-256 校验值 |

当前版本信息：

| 项目 | 值 |
|---|---|
| 上游版本 | `v0.3.0-rc.5` |
| 上游源码标签 | `dsh-v0.3.0-rc.5` |
| 架构 | macOS x64（Intel） |
| 文件名 | `deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg` |
| 大小 | 310,975,041 字节（296.57 MB） |
| SHA-256 | `85393f3bef733061aab6dda260bb8c9283b35793c5c850aa859344c58a6d6b33` |
| 签名状态 | 未签名（ad-hoc / 无 Developer ID、无公证） |
| 发布日期 | 2026-12-25 |
| 首次构建 | Actions run `51701665044`（`macos-26-intel`） |

> 后续版本请始终以 [Releases 最新页面](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest) 为准，本表格仅记录首个版本。

## 系统要求

- **Intel Mac**（x86_64，2015 年及之后的多数机型均可）；
- macOS 13 Ventura 或更新版本（建议 macOS 14/15）；
- 至少 4 GB 可用磁盘空间；
- 首次启动配置模型时需要网络访问 DeepSeek API 或你使用的 OpenAI 兼容服务。

> Apple Silicon（M 系列）用户请直接使用官方桌面版；本项目的 x64 包虽可通过 Rosetta 2 运行，但不建议作为首选。

## 安装

完整步骤与常见问题见 **[docs/INSTALL.md](docs/INSTALL.md)**，简要流程：

1. 下载 `.dmg` 并校验 SHA-256（可选但推荐）：
   ```bash
   shasum -a 256 deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg
   # 应为 85393f3bef733061aab6dda260bb8c9283b35793c5c850aa859344c58a6d6b33
   ```
2. 双击挂载 DMG，把 **DeepSeek Harness** 拖进“应用程序”。
3. 第一次打开：在“应用程序”里 **右键 → 打开 → 再点“打开”**。
   如果被拦截，在终端执行：
   ```bash
   xattr -dr com.apple.quarantine "/Applications/DeepSeek Harness.app"
   ```
4. 启动后按向导配置模型 API Key，即可开始使用。

## 本次构建包含什么

✅ 与官方桌面端同源的 DSH Desktop 0.3.0-rc.5 主程序与内置运行时（Node、pnpm、dsh Host）
✅ 模型 provider 配置、内置 CLI、Web UI 资源
✅ 插件体系：可在桌面端“插件 → 添加插件”安装，或使用应用内置 `dsh` CLI 管理
✅ 中文 / 英文 / 多语言界面资源

## 已知限制

- ⚠️ **未签名、未公证**：首次启动需手动放行；系统更新后若应用被替换，可能需要重新放行。
- ⚠️ **不包含自动更新**：未签名构建不写入自动更新源，新版本请从本仓库 Releases 手动下载覆盖安装。
- ⚠️ **不包含已公证的 Computer Use macOS helper**：官方文档说明未签名构建不携带可用的 Computer Use helper，因此桌面操控类功能可能不可用；插件体系本身不受影响。
- ⚠️ **仅 macOS x64**：不提供 arm64、Linux 或 Windows 构建（Windows 请使用官方版本）。
- ⚠️ **非官方发布**：如遇问题请先在本仓库提 Issue，不要将其误报为 DeepSeek 官方版本缺陷。
- 上游版本可能包含 `alpha` / `rc` 预发布版本；自动更新默认跟随上游最新 Release，如只需稳定候选版本，请手动选择对应版本下载或自行构建。

## 持续更新机制

本仓库通过 GitHub Actions 实现自动化维护，不依赖维护者本机：

```text
上游新发布（deepseek-ai/deepseek-harness）
        │
        ▼
[定时] 每周一 02:00 UTC 检查最新 dsh-v* Release
        │  （也支持 Actions 页面手动触发，指定任意 dsh-v* 标签）
        ▼
[构建] macos-26-intel runner：pnpm install → package:desktop:mac:x64:unsigned
        │
        ▼
[发布] 计算 SHA-256 → 创建 GitHub Release（资产：DMG + SHA256SUMS.txt + 说明）
```

- **版本命名**：上游 `dsh-v<version>` → 本仓库 Release 标签 `mac-x64-v<version>`；
- **去重**：目标版本已存在 Release 时自动跳过，不重复构建；手动触发可勾选 `force` 强制重建；
- **构建环境**：每次均使用干净的 GitHub 托管 Intel macOS runner，构建全过程日志公开；
- **更新频率**：每周自动检查一次；上游发布重要版本后也可在 Actions 页面立即手动触发；
- **长期维护**：若 60 天内仓库无任何提交，GitHub 可能暂停定时工作流，届时在 Actions 页面手动运行一次即可恢复（也欢迎提 Issue 提醒）。

> 详细工作流说明见 [docs/BUILD.md](docs/BUILD.md)。

## 自行构建 / 复现

所有构建都在公开工作流中完成，你可以在自己的 Fork 中复现：

- 云端构建：Actions → `Build & Release Intel Mac DMG`（或仅构建的 `Build DSH Desktop for Intel Mac (unsigned)`）→ Run workflow；
- 本地构建：在 Intel Mac 上运行 [`scripts/build-on-intel-mac.command`](scripts/build-on-intel-mac.command)，脚本会自动安装便携 Node.js 24.22.3 + pnpm 11.28.5 并完成构建。

完整要求、产物路径与排障见 **[docs/BUILD.md](docs/BUILD.md)**。

## 项目结构

```text
.
├─ .github/workflows/
│  ├─ build-dsh-intel.yml   # 仅构建：生成 unsigned DMG 并作为 Actions 产物上传
│  └─ release.yml           # 自动更新：检测上游版本 → 构建 → 发布 GitHub Release
├─ docs/
│  ├─ INSTALL.md            # 安装、放行、卸载与常见问题
│  └─ BUILD.md              # 构建流程、工作流输入、复现步骤
├─ scripts/
│  └─ build-on-intel-mac.command  # Intel Mac 本地一键构建脚本
├─ CHANGELOG.md
├─ README.en.md
├─ LICENSE
└─ README.md
```

## 常见问题

<details>
<summary><b>和官方 DSH 桌面端有什么区别？</b></summary>

代码完全相同，均来自官方仓库同一标签；区别只在构建渠道与签名：官方版经过 Developer ID 签名与公证并支持自动更新，本构建未签名、不自动更新，且仅提供 Intel x64 架构。
</details>

<details>
<summary><b>为什么打开时提示“无法验证开发者”或“已损坏”？</b></summary>

因为未经过 Apple 公证。右键 App → 打开即可；若仍提示“已损坏”，执行 `xattr -dr com.apple.quarantine "/Applications/DeepSeek Harness.app"`。这不是安装包损坏，可在终端用 `shasum -a 256` 核对哈希确认。
</details>

<details>
<summary><b>插件能正常安装吗？</b></summary>

可以。本构建与官方同源同版本，保留了完整插件体系和内置运行时。请在应用内“插件 → 添加插件”安装，或退出应用后使用应用包内置的 `dsh` CLI 管理 `desktop` profile。
</details>

<details>
<summary><b>以后有新版本怎么更新？</b></summary>

关注 [Releases](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases) 页面，下载新版 DMG 覆盖安装即可。本构建不支持应用内自动更新。
</details>

<details>
<summary><b>支持 M1/M2/M3/M4 吗？</b></summary>

本项目面向 Intel x64，不提供 arm64 构建。Apple Silicon 建议直接使用官方桌面版，以获得原生性能、签名公证和自动更新。
</details>

## 免责声明与许可

- 本项目为社区维护的非官方构建，与 DeepSeek 官方无从属或背书关系；
- DeepSeek Harness 源码版权归 DeepSeek 所有，遵循 MIT License；本仓库的工作流、脚本与文档同样以 MIT License 发布；
- 请勿将本构建冒充官方签名版本分发或用于商业转载；使用本构建产生的任何风险由使用者自行承担，请遵守上游及模型服务的使用条款。

## English

An unofficial, **unsigned macOS x64 (Intel) build** of DeepSeek Harness Desktop, built from the official MIT-licensed source and automatically updated via GitHub Actions. Download the latest DMG from the [Releases](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest) page. See [README.en.md](README.en.md) for details.

## 致谢

- [deepseek-ai/deepseek-harness](https://github.com/deepseek-ai/deepseek-harness) — DeepSeek Harness 官方开源项目
- GitHub Actions 提供的 Intel macOS runner
- 所有使用、反馈与贡献者
