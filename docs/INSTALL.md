# 安装与使用指南 · Intel Mac

本文适用于本仓库发布的 **未签名 Intel x64 版 DeepSeek Harness Desktop（DSH）**。当前版本：`v0.3.0-rc.5`。

## 1. 下载

1. 打开 **[Releases 最新页面](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases/latest)**；
2. 在 Assets 中下载：
   - `deepseek-harness-<version>-mac-x64-unsigned.dmg`
   - `SHA256SUMS.txt`（校验值）
3. 把 DMG 和 `SHA256SUMS.txt` 放到 Intel Mac 的同一个文件夹（例如“下载”）。

> 需要 macOS 13 Ventura 或更新版本；建议先确认机型：左上角  → “关于本机”，芯片应显示 **Intel**。

## 2. 校验安装包（推荐）

打开“终端”，进入下载目录后执行：

```bash
shasum -a 256 -c SHA256SUMS.txt
```

看到 `deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg: OK` 即为完整无误。

也可以只计算哈希并与发布页对比：

```bash
shasum -a 256 deepseek-harness-0.3.0-rc.5-mac-x64-unsigned.dmg
# 85393f3bef733061aab6dda260bb8c9283b35793c5c850aa859344c58a6d6b33
```

## 3. 安装

1. 双击 `.dmg` 挂载镜像；
2. 把 **DeepSeek Harness** 拖到 `Applications`（应用程序）文件夹；
3. 在“应用程序”里找到它，先**不要**直接双击，而是 **右键 → 打开**；
   弹出“无法验证开发者”的窗口后，再点一次 **打开**；
4. 若系统仍阻止打开：
   - 打开 **系统设置 → 隐私与安全性**，在底部找到被阻止的 DeepSeek Harness，点击 **仍要打开**；
   - 或在终端执行：
     ```bash
     sudo xattr -dr com.apple.quarantine "/Applications/DeepSeek Harness.app"
     ```
     然后重新打开应用。

### 如果提示“应用已损坏，无法打开”

这不是安装包损坏，通常是未公证应用的 quarantine 标记导致。执行下面的命令后重试：

```bash
xattr -dr com.apple.quarantine "/Applications/DeepSeek Harness.app"
```

如果命令执行成功仍无法打开，请用 `shasum -a 256` 核对 DMG 哈希是否与发布页一致；若不一致，请重新下载。

## 4. 首次配置

1. 启动 **DeepSeek Harness**；
2. 按引导选择/配置模型服务商；
   - 使用 DeepSeek 官方 API：填入你的 API Key 即可；
   - 使用其他 OpenAI 兼容服务：在 Provider 设置中填对应 Base URL 与 Key；
3. 完成后即可新建会话使用。

> 这是本地桌面应用，你的 API Key 与会话数据保存在本机用户目录，不会上传到本项目。

## 5. 插件

本构建与官方桌面版同源同版本，**插件体系与内置运行时可正常使用**：

- 应用内：打开 **插件 → 添加插件**，按界面提示搜索/安装或导入本地插件包；
- 命令行：完全退出应用后，可用应用自带的 `dsh` CLI 管理桌面端 profile：
  ```bash
  "/Applications/DeepSeek Harness.app/Contents/Resources/runtime/cli/bin/dsh" plugin --profile desktop list
  ```
  具体子命令以 `dsh plugin --help` 为准；桌面端正在运行时请先退出再修改插件。

> 注意：操作系统级“电脑操控（Computer Use）”所需的已公证 macOS helper 不包含在未签名构建中；普通插件（工具、知识库、界面扩展等）不受影响。

## 6. 更新与卸载

- **更新**：本构建不支持应用内自动更新。关注 [Releases](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/releases)，下载新版 DMG 后拖入“应用程序”选择“替换”即可；用户数据会保留。
- **卸载**：把 `/Applications/DeepSeek Harness.app` 拖进废纸篓。若需清理个人数据，可在“访达”中前往 `~/Library/Application Support/` 与 `~/.dsh` 检查相关目录（删除前请确认其中没有你需要保留的会话）。

## 7. 常见问题

**Q：打开后立即崩溃/闪退？**
在“应用程序 → 实用工具 → 磁盘工具”确认 macOS 版本（需 13+），并查看“控制台”或终端运行：

```bash
"/Applications/DeepSeek Harness.app/Contents/MacOS/DeepSeek Harness"
```

将报错信息附在 Issue 中。

**Q：Intel Mac 用起来性能如何？**
原生 x86_64 应用，不是 Rosetta 转译，性能与官方同源版本一致；主要瓶颈是模型 API 网络与上下文长度。

**Q：我的 Mac 是 M 系列芯片，可以用吗？**
可以用 Rosetta 2 运行，但不建议；请优先使用官方 Apple Silicon 版。

**Q：有自动更新吗？**
没有。未签名构建不写入更新源，请手动从 Releases 下载新版。

**Q：这是官方版本吗？**
不是。它由官方 MIT 开源代码构建，但属于社区维护的非官方发行版；请勿向 DeepSeek 官方误报问题。

**Q：macOS 提示“不是从 App Store 下载”/“无法验证开发者”正常吗？**
正常，因为未做 Developer ID 签名与公证。按第 3 步放行即可。

## 8. 获取帮助

- 在本仓库提交 [Issue](https://github.com/dreamsoul-lgtm/dsh-intel-mac-build/issues)，请附上：
  - macOS 版本（如 14.5）、Mac 型号；
  - 下载的版本号与 SHA-256 是否匹配；
  - 报错截图或终端输出；
- 上游通用使用问题可同时参考 [deepseek-ai/deepseek-harness](https://github.com/deepseek-ai/deepseek-harness)。
