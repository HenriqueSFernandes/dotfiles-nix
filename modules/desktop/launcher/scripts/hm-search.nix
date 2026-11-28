{ pkgs }:
pkgs.writeShellScriptBin "hm-search" ''
  if [ -z "$1" ]; then
    echo "" 
  else
    ${pkgs.xdg-utils}/bin/xdg-open "https://home-manager-options.extranix.com/?query=$1&release=release-25.11"
  fi
''
