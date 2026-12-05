# Format on demand: which formatter handles which filetype.
{ ... }:
{
  programs.nixvim.plugins.conform-nvim = {
    enable = true;
    settings.formatters_by_ft = {
      lua = [ "stylua" ];
      python = [ "ruff_format" "ruff_organize_imports" ];
      javascript = [ "biome" ];
      typescript = [ "biome" ];
      javascriptreact = [ "biome" ];
      go = [ "goimports" "gofumpt" ];
      typescriptreact = [ "biome" ];
      # rust = [ "rustfmt" ];
      markdown = [ "prettierd" ];
      nix = [ "nixpkgs_fmt" ];
      c = [ "clang-format" ];
      cpp = [ "clang-format" ];
      kotlin = [ "ktlint" ];
      json = [ "biome" ];
      jsonc = [ "biome" ];
      "*" = [ "codespell" ];
      "_" = [ "trim_whitespace" ];
    };
  };
}
