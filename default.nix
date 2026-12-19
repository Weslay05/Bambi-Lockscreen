{ 
  lib, stdenvNoCC, quickshellPackage, pkgs,
  ... }:
let
  qs = quickshellPackage.withModules [
      #pkgs.kdePackages.qtwayland
      #pkgs.kdePackages.qtpositioning
      #pkgs.kdePackages.qtlocation
      #pkgs.kdePackages.syntax-highlighting
      #pkgs.gsettings-desktop-schemas
      #pkgs.qt6.qtbase
      #pkgs.qt6.qtdeclarative
      #pkgs.qt6.qt5compat
      #pkgs.qt6.qtimageformats
      #pkgs.qt6.qtmultimedia
      #pkgs.qt6.qtquicktimeline
      #pkgs.qt6.qtsensors
      #pkgs.qt6.qtsvg
      #pkgs.qt6.qttools
      #pkgs.qt6.qttranslations
      #pkgs.qt6.qtvirtualkeyboard
      #pkgs.qt6.qtwayland
      #pkgs.kdePackages.kirigami
      #pkgs.kdePackages.kdialog
      #pkgs.vulkan-headers
      #pkgs.libdrm
      #pkgs.cpptrace
      #pkgs.jemalloc
  ];
  #fontconfig = pkgs.makeFontsConf {
  #  fontDirectories = [
  #    not working
  #  ];
  #};
  runtimeDeps = [
    qs

    pkgs.pam # For Authentification

    ### fonts
    # pkgs.noto-fonts-emoji-blob-bin
    # pkgs.dejavu_fonts
    # pkgs.liberation_ttf
    # pkgs.nerd-fonts.noto
    # pkgs.nerd-fonts.symbols-only
    # pkgs.material-symbols
    # pkgs.material-icons
    # pkgs.nerd-fonts.jetbrains-mono
    # pkgs.twemoji-color-font #ttf-twemoji

    # pkgs.bash
    # pkgs.inetutils

    # pkgs.dbus pkgs.xlsclients
    # pkgs.playerctl # For Displaying Music
    # pkgs.ddcutil # For getting Display Information

    # pkgs.xdg-user-dirs
    # pkgs.rsync

    # pkgs.bibata-cursors

    # pkgs.adw-gtk3
    # pkgs.kdePackages.breeze
    # pkgs.kdePackages.breeze-icons
    # #breeze-plus # TODO: Not available
    # pkgs.darkly
    # pkgs.eza

    # pkgs.fontconfig
    # pkgs.matugen
    # pkgs.xdg-user-dirs
    # pkgs.xdg-user-dirs-gtk

    # pkgs.uv
    # pkgs.gtk4
    # pkgs.libadwaita
    # pkgs.libsoup_3
    # pkgs.libportal-gtk4
    # pkgs.gobject-introspection

    # pkgs.imagemagick
  ];
in

stdenvNoCC.mkDerivation {
  pname = "bambi-lock";
  version = "1.0";

  src = ./src;

  # dontUnpack = true;
  # dontBuild = true;
  # dontPatchShebangs = true;
  # dontWrapQtApps = true;

  nativeBuildInputs = [
    pkgs.makeWrapper 
    #pkgs.qt6.wrapQtAppsHook
  ];
  #BuildInputs = [ qt6.qtbase ];
  propagatedBuildInputs = runtimeDeps;

  installPhase = ''
    mkdir -p "$out/shell"
    cp -r ./shell/. "$out"/shell

    makeWrapper "${qs}/bin/qs" \
      $out/bin/bambi-lock \
      --prefix PATH : "${lib.makeBinPath runtimeDeps}" \
      --set out "$out" \
      --add-flags "-p $out/shell"
  '';
}
