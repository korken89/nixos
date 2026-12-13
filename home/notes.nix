{
  config,
  pkgs,
  lib,
  ...
}:
{
  options.notesDirectory = lib.mkOption {
    type = lib.types.str;
    default = "$HOME/Notes";
    description = "Directory where notes are stored";
  };

  config.home.packages = [
    (pkgs.writeShellApplication {
      name = "take-notes";
      runtimeInputs = [
        pkgs.coreutils
        pkgs.findutils
        pkgs.gnugrep
        pkgs.gnused
        pkgs.util-linux
        pkgs.xdg-utils
        config.programs.rofi.finalPackage
      ];
      text = builtins.replaceStrings [ "@NOTES_DIR@" ] [ config.notesDirectory ] (
        builtins.readFile ../scripts/notes.sh
      );
    })
  ];
}
