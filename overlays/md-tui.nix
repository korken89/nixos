src: final: prev: {
  # Track main for unreleased fixes
  md-tui = prev.md-tui.overrideAttrs (old: {
    version = "${old.version}-unstable-${builtins.substring 0 8 src.lastModifiedDate}";
    inherit src;
    cargoDeps = final.rustPlatform.importCargoLock { lockFile = "${src}/Cargo.lock"; };
    # aws-lc-sys links against the system AWS-LC
    buildInputs = (old.buildInputs or [ ]) ++ [ final.aws-lc ];
    meta = old.meta // {
      changelog = "https://github.com/henriklovhaug/md-tui/blob/${src.rev}/CHANGELOG.md";
    };
  });
}
