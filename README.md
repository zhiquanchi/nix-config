# nix-config

用 Nix 声明这台 Mac 的现状（2026-12 环境快照）。

## 结构

- `flake.nix` — 输入与 darwinConfiguration `chasezhideMacBook-Air`
- `modules/darwin.nix` — 系统层：Nix 设置、nix-homebrew（接管 /opt/homebrew）、brew taps/formulae/casks、系统默认项
- `modules/home.nix` — 用户层：home-manager 包与 dotfiles

## 首次启用

```bash
cd ~/nix-config
./bootstrap.sh          # 需要输入 sudo 密码
```

之后日常：

```bash
darwin-rebuild switch --flake ~/nix-config#chasezhideMacBook-Air
brew bundle dump --file=/tmp/brew.Brewfile --force   # 对照检查新增的 brew 包
```

## 说明

- Homebrew 仍由 brew 实际安装，只是列表由 Nix 声明；`onActivation.cleanup = "none"`，不会删你没声明的包。
- 现有 `~/.config/fish/config.fish`、`~/.config/nvim` 暂未接管，避免被 home-manager 覆盖；迁移时用 `home.file` 或 `programs.*` 并接受 `.hm-bak` 备份。
- 首次 switch 后 `/etc/nix/nix.conf` 由 nix-darwin 接管，flakes 变为全局默认。
