{
  config,
  pkgs,
  ...
}:
{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "audio-output";
      runtimeInputs = [
        pkgs.coreutils
        pkgs.jq
        pkgs.libnotify
        pkgs.pulseaudio
        config.programs.rofi.finalPackage
      ];
      text = builtins.readFile ../scripts/audio-output.sh;
    })
  ];
}
