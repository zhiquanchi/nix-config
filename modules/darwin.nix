{ inputs, lib, ... }:

let
  user = "chase.zhi";
in
{
  # ---------- Nix 本体 ----------
  nix.enable = true; # 由 nix-darwin 接管 /etc/nix/nix.conf 与 nix-daemon

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "@admin" "root" user ];
    warn-dirty = false;
    keep-outputs = true;
    keep-derivations = true;

    # 国内加速：USTC 镜像与官方 cache 内容一致、共用签名，官方源保留作为回退
    extra-substituters = [ "https://mirrors.ustc.edu.cn/nix-channels/store" ];
  };

  # 自动 GC：每周日凌晨 3 点清理 14 天前的包
  nix.gc = {
    automatic = true;
    interval = { Weekday = 7; Hour = 3; Minute = 0; };
    options = "--delete-older-than 14d";
  };
  nix.optimise.automatic = true;

  # ---------- Homebrew（用 Nix 声明，保留现有安装） ----------
  nix-homebrew = {
    enable = true;
    user = user;
    enableRosetta = false;
    autoMigrate = true; # 接管已有的 /opt/homebrew
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
    };
  };

  homebrew = {
    enable = true;
    # 只安装声明的包，不删除未声明的包（确认列表无误后可改为 "uninstall" 或 "zap"）
    onActivation.cleanup = "none";
    onActivation.autoUpdate = false;
    onActivation.upgrade = false;

    taps = [
      "aboudjem/tap"
      "alexsjones/llmfit"
      "gromgit/fuse"
      "hudochenkov/sshpass"
      "nikitabobko/tap"
      "y3owk1n/tap"
    ];

    brews = [
      "aichat"
      "alexsjones/llmfit/llmfit"
      "aliyun-cli"
      "aria2"
      "ast-grep"
      "atuin"
      "bat"
      "btop"
      "caddy"
      "dasel"
      "docker"
      "dtc"
      "duf"
      "dust"
      "duti"
      "eza"
      "fd"
      "ffmpeg"
      "fish"
      "fnm"
      "fvm"
      "fzf"
      "gh"
      "git-filter-repo"
      "gitui"
      "go"
      "gromgit/fuse/ntfs-3g-mac"
      "hudochenkov/sshpass/sshpass"
      "hyperfine"
      "jadx"
      "just"
      "lazygit"
      "libffi"
      "llama.cpp"
      "macchina"
      "meson"
      "mkcert"
      "mole"
      "mysql@8.4"
      "neovim"
      "openjdk@17"
      "pandoc"
      "pango"
      "payload-dumper-go"
      "poppler"
      "procs"
      "ripgrep"
      "rtk"
      "rust"
      "sd"
      "sevenzip"
      "tmux"
      "tokei"
      "tomcat@9"
      "yazi"
      "zoxide"
    ];

    casks = [
      "android-commandlinetools"
      "android-platform-tools"
      "bitwarden"
      "font-jetbrains-mono-nerd-font"
      "ghostty"
      "keepingyouawake"
      "linearmouse"
      "macfuse"
      "obs"
      "orbstack"
      "raycast"
      "skim"
      "sleepless"
      "snipaste"
      "ths"
      "tinycast"
      "wpsoffice"
      "zotero"
    ];
  };

  # ---------- 系统 ----------
  system.primaryUser = user;
  system.stateVersion = 6;
  nixpkgs.hostPlatform = lib.mkDefault "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  users.users."chase.zhi" = {
    name = user;
    home = "/Users/chase.zhi";
  };

  system.defaults = {
    NSGlobalDomain = {
      AppleMeasurementUnits = "Centimeters";
      AppleMetricUnits = 1;
      AppleShowAllExtensions = true;
      NSAutomaticCapitalizationEnabled = false;
    };
    dock = {
      tilesize = 64;
      autohide = false;
      show-recents = false;
    };
    finder = {
      AppleShowAllExtensions = true;
      ShowPathbar = true;
      ShowStatusBar = true;
      _FXShowPosixPathInTitle = true;
    };
  };
}
