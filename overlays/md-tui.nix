src: final: prev: {
  # Track main for unreleased fixes
  md-tui = prev.md-tui.overrideAttrs (old: {
    version = "${old.version}-unstable-${builtins.substring 0 8 src.lastModifiedDate}";
    inherit src;
    cargoDeps = final.rustPlatform.importCargoLock { lockFile = "${src}/Cargo.lock"; };
    meta = old.meta // {
      changelog = "https://github.com/henriklovhaug/md-tui/blob/${src.rev}/CHANGELOG.md";
    };
  });
}
