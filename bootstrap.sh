#!/usr/bin/env bash
# 首次启用：给当前用户打开 flakes，再用 nix run 启动 darwin-rebuild（需要 sudo 密码）
set -euo pipefail

mkdir -p "$HOME/.config/nix"
if ! grep -q '^experimental-features' "$HOME/.config/nix/nix.conf" 2>/dev/null; then
  echo 'experimental-features = nix-command flakes' >> "$HOME/.config/nix/nix.conf"
fi

cd "$(dirname "$0")"
nix run nix-darwin/master#darwin-rebuild -- switch --flake ".#chasezhideMacBook-Air"
