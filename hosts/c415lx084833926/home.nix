{ pkgs, inputs, config, opencode, ... }:

{
  home.username = "elmar";
  home.homeDirectory = "/home/elmar";
  home.sessionVariables = {
    DIRENV_LOG_FORMAT = "";
  };

  home.file = {
    # Suppress kwin opengl loggs due to: https://bugs.kde.org/show_bug.cgi?id=511852
    # Or set nvidia card as first device: https://bbs.archlinux.org/viewtopic.php?pid=2275751#p2275751
    # which shifts composing to the dedicated GPU (GPU will be active all the time)
    ".config/systemd/user/plasma-kwin_wayland.service.d/override.conf".text = ''
      [Service]
      # Environment=QT_LOGGING_RULES=kwin_scene_opengl=false
      # Environment=KWIN_DRM_DEVICES=/dev/dri/card0:/dev/dri/card1
    '';
    "Projects/.directory".text = ''
      [Desktop Entry]
      Icon=folder-script
    '';
    # TODO: Check if the scdaemon config is required.
    ".gnupg/scdaemon.conf".text = ''
      reader-port Yubico Yubi
      disable-ccid
    '';
  };

  sops = {
    defaultSopsFile = ../../secrets/secrets.yaml;
    age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    secrets = {
      googleApiKey = {};
      googleBaseUrl = {};
      mistralApiKey = {};
      mistralBaseUrl = {};
      moonshotApiKey = {};
      moonshotBaseUrl = {};
      nxAnthropicBedrockApiKey = {};
      nxAnthropicBedrockBaseUrl = {};
      nxAnthropicVertexApiKey = {};
      nxAnthropicVertexBaseUrl = {};
      nxGoogleApiKey = {};
      nxGoogleBaseUrl = {};
      nxGoogleApiKey2 = {};
      nxGoogleBaseUrl2 = {};
      nxMoonshotApiKey = {};
      nxMoonshotBaseUrl = {};
      nxOpenAiApiKey = {};
      nxOpenAiBaseUrl = {};
      nxZhipuApiKey = {};
      nxZhipuBaseUrl = {};
      aiGwApiKey = {};
      aiGwBaseUrl = {};
      ghMcpToken = {};
    };
  };

  # set cursor size and dpi for 4k monitor
  xresources.properties = {
    "Xcursor.size" = 12;
    "Xft.dpi" = 172;
  };

  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    rustup
    krita
    blender
    inkscape
    telegram-desktop
    drawio
    picoscope
    kdePackages.kcolorchooser
    kdePackages.kgpg
    kdePackages.krdc
    kdePackages.kruler
    kdePackages.kdeconnect-kde
    kubectl
    k9s
    virt-manager
    zellij
    spnavcfg
    inputs.spacenav-rs.packages.${pkgs.system}.default
    scrcpy
    zed-editor
    lazygit
    # qgis # Geographic Information System # TODO: enable when pdal build is fixed.
    solaar # Device manager for many Logitech products.
    github-cli
    jetbrains-toolbox
    teams-for-linux
    difftastic

    # archives
    zip
    xz
    unzip
    p7zip

    # utils
    ripgrep # recursively searches directories for a regex pattern
    jq # A lightweight and flexible command-line JSON processor
    yq-go # yaml processor https://github.com/mikefarah/yq
    fzf # A command-line fuzzy finder

    # networking tools
    mtr # A network diagnostic tool
    iperf3
    dnsutils  # `dig` + `nslookup`
    socat # replacement of openbsd-netcat
    nmap # A utility for network discovery and security auditing
    ipcalc  # it is a calculator for the IPv4/v6 addresses
    dhcping

    # misc
    cowsay
    file
    which
    tree
    gnused
    gnutar
    gawk
    zstd
    gnupg
    wl-clipboard

    # nix related
    #
    # it provides the command `nom` works just like `nix`
    # with more details log output
    nix-output-monitor
    nixd # nix LSP

    btop  # replacement of htop/nmon
    iotop # io monitoring
    iftop # network monitoring

    # system call monitoring
    strace # system call monitoring
    ltrace # library call monitoring
    lsof # list open files

    # system tools
    lshw
    sysstat
    lm_sensors # for `sensors` command
    ethtool
    pciutils # lspci
    usbutils # lsusb
    gpu-viewer
  ];

  opencode = {
    enable = true;
    commands = [
      "caveman"
      "domain-modeling"
      "grilling"
      "handoff"
      "implement"
      "research"
      "retro"
      "wait-what"
      "wrap-up"
      "writing-for-agents"
    ];
    skills = [
      "journal"
      "todos"
    ];
    defaults = {
      agent = "plan";
      model = "mistral/zai-glm-5-3";
      small_model = "mistral/mistral-medium-latest";
    };
    agents = {
      build = opencode.presets.agents.build // {
        tools = opencode.presets.tools.github;
      };
      debug = opencode.presets.agents.debug;
      plan = opencode.presets.agents.plan // {
        tools = opencode.presets.tools.github;
      };
      teach = opencode.presets.agents.teach;
      brainstorm = opencode.presets.agents.brainstorm;
      proofread = opencode.presets.agents.proofread;
      codemate = opencode.presets.agents.codemate;
    };
    providers = {
      google = opencode.presets.providers.google // {
        api.url = "{file:${config.sops.secrets.googleBaseUrl.path}}";
        api.key = "{file:${config.sops.secrets.googleApiKey.path}}";
      };
      mistral = opencode.presets.providers.mistral // {
        api.url = "{file:${config.sops.secrets.mistralBaseUrl.path}}";
        api.key = "{file:${config.sops.secrets.mistralApiKey.path}}";
      };
      moonshot = opencode.presets.providers.moonshot // {
        api.url = "{file:${config.sops.secrets.moonshotBaseUrl.path}}";
        api.key = "{file:${config.sops.secrets.moonshotApiKey.path}}";
      };
      aigw = opencode.presets.providers.aigw // {
        api.url = "{file:${config.sops.secrets.aiGwBaseUrl.path}}";
        api.key = "{file:${config.sops.secrets.aiGwApiKey.path}}";
      };
      nx-anthropic-bedrock = opencode.presets.providers.nx-anthropic-bedrock // {
        api.url = "{file:${config.sops.secrets.nxAnthropicBedrockBaseUrl.path}}";
        api.key = "{file:${config.sops.secrets.nxAnthropicBedrockApiKey.path}}";
      };
      nx-anthropic-vertex = opencode.presets.providers.nx-anthropic-vertex // {
        api.url = "{file:${config.sops.secrets.nxAnthropicVertexBaseUrl.path}}";
        settings.accessToken = "{file:${config.sops.secrets.nxAnthropicVertexApiKey.path}}";
      };
      ollama = opencode.presets.providers.ollama;
    };
    mcp = {
      github = {
        enable = true;
        pat = "{file:${config.sops.secrets.ghMcpToken.path}}";
      };
    };
  };

  sshconfig.enable = true;

  firefox.enable = true;

  freecad = {
    enable = true;
    weekly = true;
    tag = "weekly-2026.12.09";
    version = "27.1.0";
    # Update hash: nix run nixpkgs#nix-prefetch-github -- --fetch-submodules FreeCAD FreeCAD --rev <tag>
    srcHash = "sha256-oTSZkXdr1wq73mXUQrexxxl2gFgTuYnG9zzYsiDeKXI=";
  };

  kicad.enable = true;

  jetbrains = {
    defaultVmOptions = {
      minMemory = 4096;
      maxMemory = 16384;
      fileLimits = {
        intellisense = 10000;
        contentLoad = 25000;
      };
      extraOptions = [
        "-Dide.browser.jcef.gpu.disable=true"
      ];
    };
    rustRover = {
      enable = true;
      version = "2026.3.2";
      checksum = "6ad687d620a489a6a7cded70f035811896796028e035a0559c23e730e9e1280c";
    };
    intellij = {
      enable = true;
      version = "2026.3.1";
      checksum = "4c7d26bd9241e188f6a419c22d22ce08510fd0a769489573626987bed15ea4f5";
    };
    pycharm = {
      enable = true;
      version = "2026.3.1";
      checksum = "7f752e01cb46f2d62849379ba297b59254defd13ed092ba038e30696c10a6fc4";
    };
  };

  bacon = {
    enable = true;
  };

  git = {
    enable = true;
    userName = "Elmar Schug";
    userEmail = "elmar.schug@jayware.org";
  };

  helix.enable = true;

  litellm = {
    enable = false;
    service.enable = true;
  };

  bat.enable = true;
  eza.enable = true;

  konsole.enable = true;

  plasma.enable = true;

  zsh = {
    enable = true;
    plugins = [ "git" "rust" "docker" "kubectl" "helm" "argocd" "aws" "podman" ];
    aliases = {
      "oc" = "opencode";
    };
  };

  zellij = {
    enable = true;
  };

  wezterm = {
    enable = true;
  };

  prusa-slicer = {
    enable = true;
  };

  vibe.enable = false;

  programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
    config.global.warn_timeout = "1h"; # https://github.com/direnv/direnv/blob/master/man/direnv.toml.1.md
  };

  programs.starship = {
    enable = true;
  };

  # This value determines the home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update home Manager without changing this value. See
  # the home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.05";

  # Let home Manager install and manage itself.
  programs.home-manager.enable = true;
}

