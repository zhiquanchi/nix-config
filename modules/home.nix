{ pkgs, ... }:

let
  user = "chase.zhi";
in
{
  home.username = user;
  home.stateVersion = "25.11";

  # 只放 Homebrew 里没有、或打算迁到 Nix 的工具。
  # 与 brew 重复的工具（ripgrep/fd/bat/...）先留在 brew，迁移时再从这里接管。
  home.packages = with pkgs; [
    jq
    yq-go
    tree
    wget
    rclone
    yt-dlp
    nmap
    httpie
    shellcheck
    nix-tree
    nixfmt
    nvd
  ];

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "zhiquanchi";
        email = "zhiquanchi@qq.com";
      };
      init.defaultBranch = "main";
      log.date = "format:%y-%m-%d %H:%M";
      pull.rebase = false;
      core.pager = "delta";
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableFishIntegration = true;
  };

  programs.home-manager.enable = true;

  # 让交互式 fish 能找到 nix profile 里的可执行文件（追加在末尾，不抢 brew 的优先级）
  home.file.".config/fish/conf.d/nix-profile.fish".text = ''
    if test -d ~/.nix-profile/bin
        fish_add_path --global --move-to-front /nix/var/nix/profiles/default/bin
        fish_add_path --append ~/.nix-profile/bin
    end
  '';
}
