# Changelog

本项目的版本号跟随上游 DeepSeek Harness；Release 标签格式为 `mac-x64-v<上游版本>`。

## [mac-x64-v0.3.0-rc.5] - 2026-12-25

首个公开版本。

### Added

- 基于上游 `deepseek-ai/deepseek-harness` 标签 `dsh-v0.3.0-rc.5` 构建的未签名 Intel x64 DMG：
  - `deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg`
  - 大小：310,975,041 字节（296.57 MB）
  - SHA-256：`85393f3bef733061aab6dda260bb8c9283b35793c5c850aa859344c58a6d6b33`
- GitHub Actions 构建工作流 `build-dsh-intel.yml`（仅构建，上传 Actions 产物）。
- 自动更新发布工作流 `release.yml`（每周检测上游 Release → 构建 → 发布 GitHub Release）。
- Intel Mac 本地一键构建脚本 `scripts/build-on-intel-mac.command`。
- 中文 / 英文 README、安装指南与构建说明。

### Notes

- 未签名（ad-hoc），未公证；首次启动需手动放行 Gatekeeper。
- 不包含应用内自动更新与已公证的 Computer Use macOS helper。
- 首个构建运行于 GitHub Actions run [`51701665044`](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/runs/51701665044)，runner 为 `macos-26-intel`。
