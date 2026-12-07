{ ... }:
let
  esc = builtins.fromJSON ''"\u001b"'';
in
{
  # Stylix sets font and opacity, colors are the VS Code Dark+ terminal palette
  stylix.targets.alacritty.colors.enable = false;

  programs.alacritty = {
    enable = true;
    settings = {
      keyboard.bindings = [
        {
          key = "Return";
          mods = "Shift";
          chars = "${esc}\r";
        }
      ];

      colors = {
        primary = {
          foreground = "#d4d4d4";
          background = "#1e1e1e";
        };
        cursor = {
          text = "#1e1e1e";
          cursor = "#aeafad";
        };
        selection = {
          text = "CellForeground";
          background = "#264f78";
        };
        normal = {
          black = "#000000";
          red = "#cd3131";
          green = "#0dbc79";
          yellow = "#e5e510";
          blue = "#2472c8";
          magenta = "#bc3fbc";
          cyan = "#11a8cd";
          white = "#e5e5e5";
        };
        bright = {
          black = "#666666";
          red = "#f14c4c";
          green = "#23d18b";
          yellow = "#f5f543";
          blue = "#3b8eea";
          magenta = "#d670d6";
          cyan = "#29b8db";
          white = "#e5e5e5";
        };
      };
    };
  };
}
