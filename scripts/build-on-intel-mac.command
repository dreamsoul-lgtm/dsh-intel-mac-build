#!/bin/bash
# DeepSeek Harness Desktop for Intel Mac — local unsigned build script.
# Double-click this file in Finder (Terminal opens), or run:
#   bash build-on-intel-mac.command
# It installs portable Node.js + pnpm inside ~/dsh-build (no sudo), clones the
# pinned upstream source, builds an unsigned x64 DMG, and copies it to Desktop.
set -euo pipefail

DSH_TAG="${DSH_TAG:-dsh-v0.3.0-rc.5}"
NODE_VERSION="24.22.3"
PNPM_VERSION="11.28.5"
WORK="$HOME/dsh-build"
TOOLS="$WORK/tools"
SRC="$WORK/deepseek-harness"

echo "============================================================"
echo " DeepSeek Harness Desktop — Intel Mac 本地构建"
echo " 源码版本: $DSH_TAG"
echo "============================================================"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "错误：此脚本只能在 macOS 上运行。"
  exit 1
fi

ARCH="$(uname -m)"
if [ "$ARCH" != "x86_64" ]; then
  echo "提示：当前架构为 $ARCH；本脚本针对 Intel Mac (x86_64)。"
  echo "若这是 Apple Silicon，也可以继续用 Rosetta 构建 x64；如不需要请按 Ctrl+C。"
  sleep 5
fi

echo "macOS: $(sw_vers -productVersion)  ($(uname -m))"

if ! xcode-select -p >/dev/null 2>&1; then
  echo "首次构建需要 Xcode Command Line Tools。"
  echo "将弹出安装窗口，安装完成后请重新双击本脚本。"
  xcode-select --install || true
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "缺少 git（Xcode Command Line Tools 通常自带）。请先运行: xcode-select --install"
  exit 1
fi

mkdir -p "$TOOLS" "$WORK"

NODE_DIR="$TOOLS/node-v$NODE_VERSION-darwin-x64"
if [ ! -x "$NODE_DIR/bin/node" ]; then
  echo ">> 下载 Node.js $NODE_VERSION (darwin-x64)..."
  curl -fL --retry 3 --retry-delay 2 \
    -o "$TOOLS/node.tar.gz" \
    "https://nodejs.org/dist/v$NODE_VERSION/node-v$NODE_VERSION-darwin-x64.tar.gz"
  tar -xzf "$TOOLS/node.tar.gz" -C "$TOOLS"
  rm -f "$TOOLS/node.tar.gz"
fi

PNPM_HOME="$TOOLS/pnpm"
if [ ! -x "$PNPM_HOME/node_modules/.bin/pnpm" ]; then
  echo ">> 安装 pnpm $PNPM_VERSION 到 $PNPM_HOME..."
  mkdir -p "$PNPM_HOME"
  "$NODE_DIR/bin/npm" install --prefix "$PNPM_HOME" "pnpm@$PNPM_VERSION" --no-audit --no-fund
fi
export PATH="$NODE_DIR/bin:$PNPM_HOME/node_modules/.bin:$PATH"

echo ">> 工具版本:"
node -v
pnpm -v
git --version

if [ ! -d "$SRC/.git" ]; then
  echo ">> 浅克隆 DeepSeek Harness 源码 ($DSH_TAG)..."
  git clone --depth 1 --branch "$DSH_TAG" \
    https://github.com/deepseek-ai/deepseek-harness.git "$SRC"
else
  echo ">> 复用已有源码目录并切换到 $DSH_TAG..."
  git -C "$SRC" fetch --depth 1 origin tag "$DSH_TAG" || true
  git -C "$SRC" checkout -f "$DSH_TAG"
fi

cd "$SRC"

echo ">> 安装项目依赖（可能需要 5–15 分钟，取决于网速）..."
pnpm install --frozen-lockfile

echo ">> 开始构建未签名 Intel DMG（可能需要 15–40 分钟）..."
pnpm run package:desktop:mac:x64:unsigned

DMG="$(ls -t apps/desktop/.desktop-build/targets/mac-x64/unsigned-artifacts/*.dmg 2>/dev/null | head -n 1 || true)"
if [ -z "$DMG" ]; then
  echo "构建结束但未找到 DMG，请查看上面的日志。"
  exit 1
fi

cp -f "$DMG" "$HOME/Desktop/"
OUT="$HOME/Desktop/$(basename "$DMG")"
echo ""
echo "============================================================"
echo "构建完成：$OUT"
echo "大小：$(du -h "$OUT" | cut -f1)"
echo ""
echo "安装方法："
echo "  1. 双击 DMG，把 DeepSeek Harness 拖到“应用程序”。"
echo "  2. 首次打开若被 Gatekeeper 拦截：右键 App → 打开；或执行"
echo "     xattr -dr com.apple.quarantine '/Applications/DeepSeek Harness.app'"
echo "  3. 这是未签名的本地构建，不含自动更新，插件可在桌面端内安装。"
echo "============================================================"
