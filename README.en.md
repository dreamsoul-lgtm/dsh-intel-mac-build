# DeepSeek Harness Desktop · Intel Mac Builds

[![Build & Release](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/workflows/release.yml/badge.svg)](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/actions/workflows/release.yml)
[![Latest Release](https://img.shields.io/github/v/release/dreamsoul-lgtm/dsh-intel-mac-build?display_name=tag&sort=semver)](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)
[![Platform](https://img.shields.io/badge/platform-macOS%20x64-000000?logo=apple&logoColor=white)](#requirements)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

**Unofficial, continuously updated, unsigned macOS x64 (Intel) builds of DeepSeek Harness Desktop**, compiled from the official MIT-licensed source by GitHub Actions on an Intel macOS runner.

[简体中文](README.md) · [English](README.en.md) · [Русский](README.ru.md) · [Français](README.fr.md) · [Español](README.es.md)

[Install Guide (中文)](docs/INSTALL.md) · [Build Notes (中文)](docs/BUILD.md) · [Changelog](CHANGELOG.md)

> [!IMPORTANT]
> This is a **community build**, not an official DeepSeek release. The DMG is **not Developer ID signed or notarized**; macOS Gatekeeper requires a one-time manual approval on first launch.

## Why this project?

DeepSeek Harness Desktop is officially distributed for **Apple Silicon only**. The official CDN still hosts an old Intel x64 DMG from October 2026, which is outdated and cannot keep up with the plugin/runtime ecosystem. The official source already ships a `mac-x64` packaging target, so this repository builds it from the latest upstream source and publishes it automatically.

## Download

Head to **[Releases · Latest](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)**:

| Asset | Description |
|---|---|
| `deepseek-harness-<version>-mac-x64-unsigned.dmg` | Unsigned Intel Mac installer image |
| `SHA256SUMS.txt` | SHA-256 checksum |

Current release: **v0.3.0-rc.5** (upstream tag `dsh-v0.3.0-rc.5`)

- File: `deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg`
- Size: 310,975,041 bytes (296.57 MB)
- SHA-256: `85393f3bef733061aab6dda260bb8c9283b35793c5c850aa859344c58a6d6b33`
- Built: 2026-12-25 · Actions run `51701665044` · `macos-26-intel`

## Requirements

- Intel Mac (x86_64)
- macOS 13 Ventura or later (14/15 recommended)
- About 4 GB free disk space
- Network access to DeepSeek API or your OpenAI-compatible provider

## Install

1. Verify the checksum:
   ```bash
   shasum -a 256 deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg
   ```
2. Open the DMG and drag **DeepSeek Harness** into `Applications`.
3. First launch: right-click the app → **Open** → **Open**. If macOS still blocks it:
   ```bash
   xattr -dr com.apple.quarantine "/Applications/DeepSeek Harness.app"
   ```
4. Configure your model provider in the setup wizard.

For detailed Chinese instructions and troubleshooting, see [docs/INSTALL.md](docs/INSTALL.md).

## What's included / known limitations

**Included:** the full DSH Desktop 0.3.0-rc.5 app, bundled runtime (Node, pnpm, dsh Host), model provider configuration, built-in CLI, plugin system, and localized UI resources — all built from the same upstream source tag as the official release.

**Limitations:**

- Unsigned and unnotarized (ad-hoc signing only); Gatekeeper approval required on first launch.
- **No in-app auto-update** — download new releases from this repository.
- **No notarized Computer Use macOS helper**; Computer Use desktop automation may be unavailable. The plugin system is unaffected.
- Intel x64 only; Apple Silicon users should use the official arm64 build.
- Upstream releases may be alpha/rc; the automated release follows the latest upstream Release.

## Continuous updates

A scheduled GitHub Actions workflow checks upstream releases **every Monday at 02:00 UTC** (and can be triggered manually with any `dsh-v*` tag):

1. Resolve the latest upstream `dsh-v*` release tag;
2. Skip if a release for that version already exists;
3. Build `package:desktop:mac:x64:unsigned` on a clean `macos-26-intel` runner;
4. Publish a GitHub Release tagged `mac-x64-v<version>` with the DMG, `SHA256SUMS.txt`, install notes and checksums.

See [docs/BUILD.md](docs/BUILD.md) for the workflow details and how to reproduce the build locally or in your own fork.

## Reproduce locally

On an Intel Mac, run [`scripts/build-on-intel-mac.command`](scripts/build-on-intel-mac.command). It installs portable Node.js 24.22.3 + pnpm 11.28.5 under `~/dsh-build` (no sudo), clones the pinned upstream tag, builds the unsigned DMG and copies it to your Desktop.

## License & disclaimer

This is an unofficial community project, not affiliated with or endorsed by DeepSeek. DeepSeek Harness is MIT-licensed; the workflows, scripts and documentation in this repository are also released under the MIT License. Do not misrepresent these builds as official signed releases.
