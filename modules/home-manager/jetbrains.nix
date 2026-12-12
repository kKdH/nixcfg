{ pkgs, lib, config, ... }:

let
  cfg = config.jetbrains;

  fileLimitsOptions = with lib.types; submodule {
    options = {
      intellisense = lib.mkOption {
        type = nullOr ints.positive;
        default = null;
      };
      contentLoad = lib.mkOption {
        type = nullOr ints.positive;
        default = null;
      };
    };
  };

  mkVmOptions = { defaultAwtToolkit ? null }:
    with lib.types; submodule {
      options = {
        minMemory = lib.mkOption {
          type = nullOr ints.positive;
          default = null;
        };
        maxMemory = lib.mkOption {
          type = nullOr ints.positive;
          default = null;
        };
        awtToolkit = lib.mkOption {
          type = nullOr (enum [ "wayland" "x11" ]);
          default = defaultAwtToolkit;
        };
        fileLimits = lib.mkOption {
          type = nullOr fileLimitsOptions;
          default = null;
        };
        extraOptions = lib.mkOption {
          type = listOf str;
          default = [ ];
        };
      };
    };

  ideaOptions = lib.types.submodule {
    options = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };
      version = lib.mkOption {
        type = lib.types.str;
      };
      checksum = lib.mkOption {
        type = lib.types.str;
      };
      vmOptions = lib.mkOption {
        type = lib.types.nullOr (mkVmOptions { });
        default = null;
      };
    };
  };

  mergeVmOptions = { overrides, defaults }:
    let
      base = if defaults != null then defaults else { };
      extra = if overrides != null then lib.filterAttrs (k: v: k != "extraOptions" && k != "fileLimits" && v != null) overrides else { };
      baseFileLimits = base.fileLimits or null;
      overrideFileLimits = if overrides != null then (overrides.fileLimits or null) else null;
      mergedFileLimits =
        if baseFileLimits == null && overrideFileLimits == null then
          null
        else
          (if baseFileLimits != null then baseFileLimits else { })
          // (if overrideFileLimits != null then lib.filterAttrs (_: v: v != null) overrideFileLimits else { });
    in
    (base // extra) // {
      fileLimits = mergedFileLimits;
      extraOptions = (base.extraOptions or [ ]) ++ (if overrides != null then overrides.extraOptions else [ ]);
    };

  renderToolkitOption = toolkit:
    if toolkit == "wayland" then
      "-Dawt.toolkit.name=WLToolkit"
    else if toolkit == "x11" then
      "-Dawt.toolkit.name=XToolkit"
    else
      abort "unknown enum variant: ${toString toolkit}";

  renderVmOptions = options:
    let
      fileLimits = options.fileLimits or null;
      intellisense = if fileLimits != null then (fileLimits.intellisense or null) else null;
      contentLoad = if fileLimits != null then (fileLimits.contentLoad or null) else null;
      lines =
        lib.optional ((options.minMemory or null) != null) "-Xms${toString options.minMemory}m"
        ++ lib.optional ((options.maxMemory or null) != null) "-Xmx${toString options.maxMemory}m"
        ++ lib.optional ((options.awtToolkit or null) != null) (renderToolkitOption options.awtToolkit)
        ++ lib.optional (intellisense != null) "-Didea.max.intellisense.filesize=${toString intellisense}"
        ++ lib.optional (contentLoad != null) "-Didea.max.content.load.filesize=${toString contentLoad}"
        ++ (options.extraOptions or [ ]);
    in
    if lines == [ ] then null else lib.concatStringsSep "\n" lines + "\n";

  mkIde = { ideCfg, pkg, urlForVersion }:
    let
      vmopts = renderVmOptions (mergeVmOptions {
        overrides = ideCfg.vmOptions;
        defaults = cfg.defaultVmOptions;
      });
      withVmopts =
        if vmopts != null then
          pkg.override {
            jetbrains = pkgs.jetbrains // {
              mkJetBrainsProduct = pkgs.jetbrains.mkJetBrainsProduct.override {
                inherit vmopts;
              };
            };
          }
        else
          pkg;
    in
    withVmopts.overrideAttrs {
      version = ideCfg.version;
      src = pkgs.fetchurl {
        url = urlForVersion ideCfg.version;
        sha256 = ideCfg.checksum;
      };
    };

  ides = [
    {
      ideCfg = cfg.intellij;
      pkg = pkgs.intellij-idea;
      # https://www.jetbrains.com/de-de/idea/nextversion/
      urlForVersion = v: "https://download.jetbrains.com/idea/idea-${v}.tar.gz";
    }
    {
      ideCfg = cfg.rustRover;
      pkg = pkgs.rust-rover;
      # https://www.jetbrains.com/de-de/rust/nextversion/
      urlForVersion = v: "https://download.jetbrains.com/rustrover/RustRover-${v}.tar.gz";
    }
    {
      ideCfg = cfg.pycharm;
      pkg = pkgs.pycharm;
      # https://www.jetbrains.com/de-de/pycharm/nextversion/
      urlForVersion = v: "https://download.jetbrains.com/python/pycharm-${v}.tar.gz";
    }
  ];

  enabledIdes = builtins.filter (ide: ide.ideCfg != null && ide.ideCfg.enable) ides;
in
{
  options = {
    jetbrains.intellij = lib.mkOption {
      type = lib.types.nullOr ideaOptions;
      default = null;
    };
    jetbrains.rustRover = lib.mkOption {
      type = lib.types.nullOr ideaOptions;
      default = null;
    };
    jetbrains.pycharm = lib.mkOption {
      type = lib.types.nullOr ideaOptions;
      default = null;
    };
    jetbrains.defaultVmOptions = lib.mkOption {
      type = lib.types.nullOr (mkVmOptions { defaultAwtToolkit = "wayland"; });
      default = { };
    };
  };

  config = lib.mkIf (enabledIdes != [ ]) {
    home.packages = map mkIde enabledIdes;
  };
}
