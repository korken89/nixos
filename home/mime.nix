{ lib, ... }:
let
  with' = app: types: lib.genAttrs types (_: app);

  browser = with' "firefox.desktop" [
    "text/html"
    "application/xhtml+xml"
    "application/x-extension-htm"
    "application/x-extension-html"
    "application/x-extension-shtml"
    "application/x-extension-xhtml"
    "application/x-extension-xht"
    "x-scheme-handler/http"
    "x-scheme-handler/https"
    "x-scheme-handler/chrome"
    "x-scheme-handler/about"
    "x-scheme-handler/unknown"
  ];

  documents = with' "okularApplication_pdf.desktop" [
    "application/pdf"
  ];

  images = with' "imv.desktop" [
    "image/png"
    "image/jpeg"
    "image/gif"
    "image/webp"
    "image/bmp"
    "image/tiff"
    "image/svg+xml"
    "image/heif"
    "image/avif"
    "image/jxl"
    "image/qoi"
  ];

  media = with' "vlc.desktop" [
    "video/mp4"
    "video/x-matroska"
    "video/webm"
    "video/quicktime"
    "video/x-msvideo"
    "video/mpeg"
    "video/ogg"
    "audio/mpeg"
    "audio/mp4"
    "audio/flac"
    "audio/ogg"
    "audio/opus"
    "audio/wav"
    "audio/x-wav"
  ];

  files = with' "thunar.desktop" [
    "inode/directory"
  ];

  archives = with' "org.gnome.FileRoller.desktop" [
    "application/zip"
    "application/x-tar"
    "application/gzip"
    "application/x-compressed-tar"
    "application/x-xz-compressed-tar"
    "application/x-zstd-compressed-tar"
    "application/x-7z-compressed"
    "application/vnd.rar"
  ];

  schemes = {
    "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
    "x-scheme-handler/ton" = "org.telegram.desktop.desktop";
    "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
    "x-scheme-handler/sgnl" = "signal.desktop";
    "x-scheme-handler/signalcaptcha" = "signal.desktop";
    "x-scheme-handler/slack" = "slack.desktop";
    "x-scheme-handler/mattermost" = "Mattermost.desktop";
    "x-scheme-handler/element" = "element-desktop.desktop";
    "x-scheme-handler/io.element.desktop" = "element-desktop.desktop";
    "x-scheme-handler/obsidian" = "md.obsidian.Obsidian.desktop";
    "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
  };
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = browser // documents // images // media // files // archives // schemes;
  };
}
