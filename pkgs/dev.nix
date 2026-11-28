# Development toolchains and deployment CLIs.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    cloudflared
    deno
    deploy-rs
    uv
    wrangler
  ];
}
