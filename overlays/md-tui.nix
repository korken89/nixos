src: final: prev:
let
  crateVersion = (final.lib.importTOML "${src}/Cargo.toml").package.version;
in
{
  # Track main for unreleased fixes
  md-tui = prev.md-tui.overrideAttrs (old: {
    version = "${crateVersion}-unstable-${builtins.substring 0 8 src.lastModifiedDate}";
    inherit src;
    cargoDeps = final.rustPlatform.importCargoLock { lockFile = "${src}/Cargo.lock"; };
    # The binary reports only the crate version
    preVersionCheck = "version=${crateVersion}";
    meta = old.meta // {
      changelog = "https://github.com/henriklovhaug/md-tui/blob/${src.rev}/CHANGELOG.md";
    };
  });
}
