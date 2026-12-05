# Language servers and their buffer-local keymaps.
{ ... }:
{
  programs.nixvim.plugins = {
    clangd-extensions.enable = true;
    flutter-tools.enable = true;
    rustaceanvim.enable = true;
    lsp = {
      enable = true;
      # Inlay hints are client-side: Neovim renders them only when explicitly
      # enabled. This defaults to false, which is why rust-analyzer (via
      # rustaceanvim, which never turns them on itself) showed no type hints.
      inlayHints = true;
      servers = {
        nil_ls.enable = true;
        tailwindcss.enable = true;
        lua_ls.enable = true;
        dockerls.enable = true;
        docker_compose_language_service.enable = true;
        nixd.enable = true;
        clangd.enable = true;
        ts_ls.enable = true;
        biome.enable = true;
        basedpyright.enable = true;
        jsonls = {
          enable = true;
          filetypes = [ "json" "jsonc" ];
        };
        # rust_analyzer = {
        #   enable = true;
        #   installCargo = true;
        #   installRustc = true;
        # };
        gopls = {
          enable = true;
          settings = {
            analyses = {
              unusedparams = true;
            };
            staticcheck = true;
            gofumpt = true;
          };
        };
        qmlls.enable = true;
        kotlin_language_server.enable = true;
        yamlls = {
          enable = true;
          settings = {
            yaml = {
              schemaStore = {
                enable = true;
                url = "https://www.schemastore.org/api/json/catalog.json";
              };
              validate = true;
              completion = true;
              hover = true;
            };

          };

        };
      };
      keymaps.lspBuf = {
        "gd" = "definition";
        "gD" = "declaration";
        "gi" = "implementation";
        "gt" = "type_definition";
        "K" = "hover";
        "<leader>rn" = "rename";
        "<leader>v" = "code_action";
      };
    };
  };
}
