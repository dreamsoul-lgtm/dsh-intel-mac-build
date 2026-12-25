# 构建说明

本项目所有安装包都由 GitHub Actions 在 GitHub 托管的 **Intel macOS runner** 上从官方源码构建，构建过程完全公开可复现。本文说明构建方式、工作流逻辑与自行复现步骤。

## 1. 构建原理

- **上游源码**：[deepseek-ai/deepseek-harness](https://github.com/deepseek-ai/deepseek-harness)（MIT）
- **目标**：`mac-x64`（x86_64）
- **命令**：`pnpm run package:desktop:mac:x64:unsigned`
- **工具链**：Node.js `24.22.3`、pnpm `11.28.5`（上游 `package.json` 固定版本）
- **运行环境**：`macos-26-intel`（GitHub 托管 Intel runner）
- **产物**：`deepseek-harness-<version>-mac-x64-unsigned.dmg`

`--unsigned` 模式由上游官方维护，会执行完整构建、运行时准备、产物完整性校验与 smoke 检查，仅跳过 Developer ID 签名、公证和更新元数据写入；Electron 应用使用 ad-hoc 签名以便本机运行。这保证了构建产物仍然是完整可用的桌面应用，但需要用户首次手动放行 Gatekeeper。

## 2. 工作流一览

### 2.1 `build-dsh-intel.yml` — 仅构建

- 触发方式：`workflow_dispatch`，可填写上游标签/分支（默认 `dsh-v0.3.0-rc.5`）；
- 步骤：检出上游源码 → 安装依赖 → 运行 `--check` 预检 → 构建未签名 DMG → 上传 Actions 产物 `dsh-mac-x64-unsigned-dmg`；
- 产物保留 14 天，不做发布，适合测试新版本。

### 2.2 `release.yml` — 自动检测 + 构建 + 发布

触发方式：

| 触发 | 说明 |
|---|---|
| `schedule` | 每周一 02:00 UTC 自动运行，检查上游最新 Release |
| `workflow_dispatch` | 手动触发；`source_ref` 可指定上游 `dsh-v*` 标签，留空自动选择最新 Release；`force=true` 可强制重建已有版本 |

Job 流程：

1. **resolve**（ubuntu-latest）
   - 使用 `GITHUB_TOKEN` 查询上游 `releases?per_page=30`，取第一个非 draft 且名称以 `dsh-v` 开头的标签；也可由 `source_ref` 指定；
   - 计算版本：`version = tag 去掉 dsh-v 前缀`；Release 标签为 `mac-x64-v<version>`；
   - 查询本仓库是否已存在同名 Release，输出 `exists`。
2. **build**（macos-26-intel）
   - 若 `exists=true` 且未设置 `force`，跳过构建；
   - 与 `build-dsh-intel.yml` 相同的构建步骤；
   - 将 DMG 与校验值上传为 Actions 产物（保留 7 天）。
3. **publish**（ubuntu-latest，需 `contents: write`）
   - 下载构建产物；
   - 生成 `SHA256SUMS.txt` 与发布说明（版本、大小、SHA-256、源码标签、构建日志链接）；
   - 若 Release 已存在（仅 `force` 情况），使用 `gh release upload --clobber` 更新资产；否则 `gh release create --latest` 创建正式 Release。

> **说明**：自动更新默认跟随上游 GitHub Release（可能包含 alpha / rc 预发布版，上游目前均为预发布标记）。如果你只希望跟进某个特定版本，可直接在 Actions 中手动触发 `release.yml` 并填写 `source_ref`。

> **定时任务提醒**：GitHub 在仓库连续 60 天无提交活动后可能自动停用定时工作流，此时进入 Actions 手动运行一次即可重新启用。

## 3. 自行复现

### 方式 A：在 GitHub 上构建（推荐）

1. Fork 或新建自己的仓库，将本仓库的 `.github/workflows/`、`scripts/` 放入其中；
2. Actions 中启用工作流；
3. 运行 `Build & Release Intel Mac DMG`，`force=true` 可覆盖同名 Release；
4. 产物会发布到你自己的 Releases 中。

### 方式 B：在 Intel Mac 本地构建

要求：

- Intel Mac（x86_64）；
- macOS 13+，已安装 Xcode Command Line Tools（终端运行 `xcode-select --install`）；
- 约 10 GB 可用磁盘（依赖 + 打包缓存）；
- 能访问 github.com、npm 仓库、nodejs.org；
- 不需要 sudo 安装 Node/pnpm：脚本会在 `~/dsh-build/tools` 下准备便携工具链。

步骤：

```bash
bash scripts/build-on-intel-mac.command
```

可选环境变量：

```bash
DSH_TAG=dsh-v0.3.0-rc.5 bash scripts/build-on-intel-mac.command
```

脚本流程：

1. 检查架构与 Xcode Command Line Tools；
2. 下载 Node.js `24.22.3` darwin-x64 与 pnpm `11.28.5` 到 `~/dsh-build/tools`；
3. 浅克隆上游源码标签到 `~/dsh-build/deepseek-harness`；
4. `pnpm install --frozen-lockfile`；
5. `pnpm run package:desktop:mac:x64:unsigned`；
6. 把生成的 DMG 复制到 `~/Desktop`。

产物路径：`apps/desktop/.desktop-build/targets/mac-x64/unsigned-artifacts/deepseek-harness-<version>-mac-x64-unsigned.dmg`

> 本地构建不依赖本仓库的签名密钥；网络受限时可配置标准 `HTTP_PROXY` / `HTTPS_PROXY` 环境变量，或设置 `DSH_DESKTOP_NPM_REGISTRY` 使用 npm 镜像。

## 4. 手动构建命令（已配置好环境时）

```bash
git clone --depth 1 --branch dsh-v0.3.0-rc.5 https://github.com/deepseek-ai/deepseek-harness.git
cd deepseek-harness
# 确保 node -v = v24.22.3，pnpm -v = 11.28.5
pnpm install --frozen-lockfile
pnpm run package:desktop:mac:x64:unsigned --check   # 可选：仅检查配置/工具链
pnpm run package:desktop:mac:x64:unsigned
```

产物位于 `apps/desktop/.desktop-build/targets/mac-x64/unsigned-artifacts/`。

## 5. 校验与验收

构建完成后建议核对：

- 文件大小与 Release 说明一致；
- `shasum -a 256 <dmg>` 与 `SHA256SUMS.txt` 一致；
- DMG 为 xz 压缩的 UDIF 镜像（文件头 `fd 37 7a 58 5a`，尾部包含 `koly` 标识）；
- 在 Intel Mac 上挂载后可以把应用拖入“应用程序”并正常启动。

> Windows 上校验的是同一份文件哈希，但无法替代在 macOS 上实际安装验证。

## 6. 常见构建失败

| 现象 | 可能原因与处理 |
|---|---|
| `desktop package: mac-x64 requires a macOS build host` | 在非 macOS 主机上执行；本构建仅支持 macOS 主机（Intel 或带 Rosetta 的 Apple Silicon） |
| `pnpm install --frozen-lockfile` 失败 | 上游依赖或网络变化；确认标签存在、检查代理/镜像 |
| 构建超时 | 首次运行需下载 Electron、运行时与 Office 资源；GitHub Actions job 上限 6 小时，一般 30–60 分钟完成 |
| Actions 没有自动运行 | 仓库 60 天无活动导致 schedule 暂停；手动 Run workflow 即可 |
| 产物无法在 Mac 打开 | 未放行 Gatekeeper 或下载损坏；参见 [INSTALL.md](INSTALL.md) |

## 7. 参考

- 上游仓库文档：`apps/desktop/packaging/README.zh.md`（“无发布签名的本地 macOS DMG”章节）
- 上游桌面端打包脚本：`apps/desktop/scripts/package-target.ts`
- 本仓库工作流：`.github/workflows/build-dsh-intel.yml`、`.github/workflows/release.yml`
