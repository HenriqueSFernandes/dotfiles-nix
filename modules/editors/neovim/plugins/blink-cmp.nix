# Completion menu.
{ ... }:
{
  programs.nixvim.plugins.blink-cmp = {
    enable = true;
    settings = {
      sources.default = [ "lsp" "path" "snippets" "buffer" ];

      keymap = {
        preset = "none";
        "<C-space>" = [ "show" "fallback" ];
        "<CR>" = [ "accept" "fallback" ];

        "<Tab>" = [ "select_next" "fallback" ];
        "<S-Tab>" = [ "select_prev" "fallback" ];
        "<Down>" = [ "select_next" "fallback" ];
        "<Up>" = [ "select_prev" "fallback" ];

        "<C-k>" = [ "show_documentation" "hide_documentation" "fallback" ];
        "<C-b>" = [ "scroll_documentation_up" "fallback" ];
        "<C-f>" = [ "scroll_documentation_down" "fallback" ];
      };

      appearance = {
        use_nvim_cmp_as_default = true;
        nerd_font_variant = "mono";
      };

      completion = {
        menu.draw.columns = [
          [ "kind_icon" ]
          [ "label" "label_description" ]
        ];
        documentation.auto_show = false;
        ghost_text.enabled = true;
      };
    };
  };
}
