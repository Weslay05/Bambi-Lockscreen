{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.bambi-qml-lockscreen;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.programs.bambi-qml-lockscreen.enable =
    lib.mkEnableOption "Bambi QML Lockscreen";

  config = lib.mkIf cfg.enable {
    home.packages = [ package ];    
  };
}