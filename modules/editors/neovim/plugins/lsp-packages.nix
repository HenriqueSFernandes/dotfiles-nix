# Language servers and formatters installed on $PATH, plus the one Ex command
# Neovim does not provide itself.
{ pkgs, ... }:
{
  programs.nixvim = {
    extraPackages = with pkgs; [
      gopls
      gofumpt
      go-tools
      gotools
      stylua
      black
      isort
      prettierd
      nixpkgs-fmt
      codespell
      clang-tools
      # Wear OS / Kotlin
      kotlin-language-server
      ktlint
      biome
      # rustfmt
      vscode-langservers-extracted
      tailwindcss-language-server
      yaml-language-server
    ];

    # Neovim ships no Ex command for inlay hints, so provide one.
    # Neovim renders hints per buffer; toggle only the current one.
    userCommands.InlayHints = {
      desc = "Toggle LSP inlay hints in the current buffer";
      command.__raw = ''
        function()
          vim.lsp.inlay_hint.enable(
            not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }),
            { bufnr = 0 }
          )
        end
      '';
    };
  };
}
