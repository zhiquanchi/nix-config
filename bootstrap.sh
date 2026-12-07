#!/usr/bin/env bash
# 首次启用：给当前用户打开 flakes，再用 nix run 启动 darwin-rebuild（需要 sudo 密码）
set -euo pipefail

mkdir -p "$HOME/.config/nix"
if ! grep -q '^experimental-features' "$HOME/.config/nix/nix.conf" 2>/dev/null; then
  echo 'experimental-features = nix-command flakes' >> "$HOME/.config/nix/nix.conf"
fi

# 首次运行还没有 nix-darwin 写的 /etc/nix/nix.conf，用 NIX_CONFIG 临时启用镜像
export NIX_CONFIG='extra-substituters = https://mirrors.ustc.edu.cn/nix-channels/store'

cd "$(dirname "$0")"
nix run nix-darwin/master#darwin-rebuild -- switch --flake ".#chasezhideMacBook-Air"
