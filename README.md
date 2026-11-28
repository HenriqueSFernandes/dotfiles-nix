# dotfiles

NixOS + Home Manager flake for `ricky-laptop` (and any machine added later).

```
flake.nix        inputs + hosts. Nothing else.
lib/             user, hostname, theme flavor/accent/font — the only place these live
hosts/           one dir per machine: hardware, boot, drivers, network, wiring
modules/         how the environment behaves: system services and user config
pkgs/            packages with no declarative config (install-only)
overlays/        nixpkgs overrides
secrets/         sops-encrypted YAML
assets/          wallpapers and other static files
docs/            guides, decisions, plans
.agents/skills/  vendored third-party agent skills (do not edit by hand)
```

## Rebuild

```sh
nh os switch                      # or: sudo nixos-rebuild switch --flake ~/dotfiles#ricky-laptop
nix build .#nixosConfigurations.ricky-laptop.config.system.build.toplevel   # check without switching
```

## Where does X go?

| You're adding… | It goes to |
| --- | --- |
| A NixOS service, kernel, or boot option | `modules/system/<topic>.nix` |
| Something machine-specific (disk, GPU bus ID, hostname) | `hosts/<host>/` |
| A CLI tool and its shell integration | `modules/shell/cli.nix` |
| A GUI app with declarative settings | `modules/<domain>/<app>/` |
| A GUI app you only install | `pkgs/gui.nix` |
| A keybind, window rule, or autostart | `modules/desktop/hyprland/lua/NN-*.lua` |
| A shell helper that lands on `$PATH` | `modules/desktop/launcher/scripts/<name>.nix` |
| A program's theme/flavor flag | `modules/theme/catppuccin.nix` |
| A wallpaper or static file | `assets/` |

## Conventions

- **`default.nix` is a pure aggregator** — imports and enable flags only. Settings live
  in named leaf files.
- **One owner per option.** If `programs.fish.*` is set in two places, that is a bug.
- **No hardcoded identity.** Use the `dotfiles` argument (`dotfiles.username`,
  `dotfiles.path`, `dotfiles.flavor`) instead of `"ricky"`, `/home/ricky/...`, `"mocha"`.
- **Packages follow their module.** A package used by exactly one module is declared
  there; only config-less installs go in `pkgs/`.
- **Data sits next to its consumer** in a named subdir (`hyprland/lua/`, `yazi/`,
  `zen/`, `pi/`). No stray config files at the repo root.
- **Numeric prefixes only where load order matters** (the Hyprland Lua files).

See [docs/structure.md](docs/structure.md) for the full tree and the reasoning.
