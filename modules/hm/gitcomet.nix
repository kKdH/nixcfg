{ pkgs, lib, config, ... }:

{
  options.gitcomet = {
    enable = lib.mkEnableOption "Enable GitComet";
  };

  config = lib.mkIf config.gitcomet.enable {
    home.packages = [
      pkgs.gitcomet
    ];
  };
}
