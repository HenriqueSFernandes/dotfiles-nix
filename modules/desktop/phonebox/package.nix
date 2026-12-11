# PhoneBox desktop agent: a .NET 10 agent that feeds an Android phone used as a
# desk panel (PC stats, media, AI-coding sessions, touch controls) over USB or
# Wi-Fi. The phone app is not packaged here — it comes from upstream's releases.
#
# Built from source instead of repackaging upstream's release zip. That zip is a
# self-contained *single-file* bundle, and patchelf (which any Nix fixup runs)
# rewrites the ELF and silently drops the appended bundle payload: the binary
# shrinks from 110 MB to 12 MB and dies at runtime with "Arithmetic overflow
# while reading bundle". Publishing as a plain directory of ELFs instead means
# everything is ordinary ELF and autoPatchelfHook applies as usual.
{ lib, stdenv, fetchFromGitHub, buildDotnetModule, dotnetCorePackages, autoPatchelfHook
, zlib, openssl, libunwind }:

buildDotnetModule (finalAttrs: {
  pname = "phonebox";
  version = "0.10.14";

  src = fetchFromGitHub {
    owner = "ersinkoc";
    repo = "phonebox";
    tag = "v${finalAttrs.version}";
    hash = "sha256-q6NrBqp2uDVB7V3rq0Gdx5cNEAQ7XXYKFJBzjeJt3WM=";
  };

  # The .csproj embeds ../..android/app/src/main/assets/www/** as resources, so
  # the build input is the whole repository, not just the agent directory.
  projectFile = "agent/PhoneBox.Agent/PhoneBox.Agent.csproj";

  dotnet-sdk = dotnetCorePackages.sdk_10_0;

  # Same deployment shape upstream ships, and cheaper than the alternative here:
  # a framework-dependent build is 11 MB but drags in the shared ASP.NET runtime
  # (a 202 MB closure) for a single app.
  selfContainedBuild = true;

  # Override upstream's -p:PublishSingleFile=true; see the file header. The
  # framework has to be named explicitly: the project sets `TargetFrameworks`
  # (plural) even on Linux, so MSBuild treats a bare publish as cross-targeting.
  dotnetInstallFlags = [
    "-f"
    "net10.0"
    "-p:PublishSingleFile=false"
  ];

  nugetDeps = ./deps.json;

  executables = [ "PhoneBoxAgent" ];

  # ICU is not needed: the project sets InvariantGlobalization for non-Windows
  # builds. These are what the runtime's native libraries link against.
  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [
    stdenv.cc.cc.lib
    zlib
    openssl
    libunwind
  ];

  # deps.json is pinned for one RID. Add the platform to meta.platforms and
  # regenerate with `nix-build -A fetch-deps && ./result` when that changes.
  runtimeId = "linux-x64";

  meta = {
    description = "Desktop agent that turns an old Android phone into a desk panel";
    homepage = "https://github.com/ersinkoc/phonebox";
    license = lib.licenses.mit;
    mainProgram = "PhoneBoxAgent";
    platforms = [ "x86_64-linux" ];
  };
})
