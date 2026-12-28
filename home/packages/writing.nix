{
  pkgs,
  inputs,
  system,
  ...
}:
{
  home.packages = with pkgs; [
    # Writing & Documentation

    # Typst
    typst
    tinymist
    typstyle

    # Markdown
    markdown-oxide
    marksman
    prettier
    inputs.mdr.packages.${system}.default # nixpkgs mdr is another tool
    inputs.figure-for-notes.packages.${system}.default
  ];
}
