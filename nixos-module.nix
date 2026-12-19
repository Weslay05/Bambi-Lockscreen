{ self, config, lib, pkgs, ... }:

let
  cfg = config.services.bambi-lockscreen;
in {
  options.services.bambi-lockscreen.enable =
    lib.mkEnableOption "Bambi QML Lockscreen";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];
  };
}