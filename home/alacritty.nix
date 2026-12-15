{ ... }:
let
  esc = builtins.fromJSON ''"\u001b"'';
in
{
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
    };
  };
}
