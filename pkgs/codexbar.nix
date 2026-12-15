# CodexBar CLI: the usage reader PhoneBox shells out to (`codexbar usage --json`)
# for provider quotas, including the paid OpenCode Go plan's 5-hour, weekly and
# monthly windows. PhoneBox has no OpenCode reader of its own (upstream issue
# #1066 was closed as not planned); CodexBar is the only path.
#
# nixpkgs carries a `codexbar` package, but its meta.platforms is aarch64-darwin
# only, so it cannot build here. This fetches upstream's own Linux archive
# instead. The musl build is a statically linked single binary, which is why no
# autoPatchelf (and no glibc floor) is needed.
#
# The resource bundle must stay next to the binary and VERSION with it, so
# everything is installed under $out/lib/codexbar and only symlinked into bin.
#
# To bump: change `version`, set the hash to lib.fakeHash, build, and paste the
# "got:" hash. The release also publishes a .sha256 file to check the download.
{ lib, stdenvNoCC, fetchurl }:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "codexbar-cli";
  version = "0.86.0";

  src = fetchurl {
    url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBarCLI-v${finalAttrs.version}-linux-musl-x86_64.tar.gz";
    hash = "sha256-3/3Kd+3kGeeH6q1U3YZ9oo+Z0qCM4ipNxnKjvVv+ohw=";
  };

  # The tarball's entries sit at its top level: no leading directory to cd into.
  sourceRoot = ".";
  dontConfigure = true;
  dontBuild = true;
  # A prebuilt Swift binary: leave it exactly as upstream shipped it.
  dontStrip = true;
  dontPatchELF = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib/codexbar $out/bin
    cp -r CodexBarCLI CodexBar_CodexBarCore.bundle VERSION THIRD_PARTY_NOTICES $out/lib/codexbar/
    ln -s CodexBarCLI $out/lib/codexbar/codexbar
    ln -s ../lib/codexbar/codexbar $out/bin/codexbar
    runHook postInstall
  '';

  meta = {
    description = "Show usage stats for AI coding-provider limits (CLI)";
    homepage = "https://github.com/steipete/CodexBar";
    license = lib.licenses.mit;
    mainProgram = "codexbar";
    # The upstream Linux archive is published per architecture, and this
    # derivation pins the x86_64 musl one.
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
