{ self, config, lib, pkgs, ... }:

let
  cfg = config.services.bambi-qml-lockscreen;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.services.bambi-qml-lockscreen.enable =
    lib.mkEnableOption "Bambi QML Lockscreen";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ package ];
  };
}