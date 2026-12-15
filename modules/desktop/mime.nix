# Single owner of XDG MIME defaults: web/JSON/text to Zen, PDFs to PdfCraft.
{ ... }:
let
  zen = builtins.listToAttrs (map
    (name: {
      inherit name;
      value = "zen-beta.desktop";
    }) [
    "application/x-extension-shtml"
    "application/x-extension-xhtml"
    "application/x-extension-html"
    "application/x-extension-xht"
    "application/x-extension-htm"
    "x-scheme-handler/unknown"
    "x-scheme-handler/mailto"
    "x-scheme-handler/chrome"
    "x-scheme-handler/about"
    "x-scheme-handler/https"
    "x-scheme-handler/http"
    "application/xhtml+xml"
    "application/json"
    "text/plain"
    "text/html"
  ]);
in
{
  xdg.mimeApps = {
    enable = true;
    associations.added = zen;
    defaultApplications = zen // {
      "application/pdf" = "ai.storyteller.pdfcraft.desktop";
    };
  };
}
