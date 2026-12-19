{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.bambi-lockscreen;
in {
  options.programs.bambi-lockscreen.enable =
    lib.mkEnableOption "Bambi QML Lockscreen";

  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];    
  };
}