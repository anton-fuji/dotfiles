set shell := ["zsh", "-cu"]

# ユーザー名は flake.nix が環境変数から読むため、評価には --impure が必要。
host := "macbook"
flake := ".#" + host
system := ".#darwinConfigurations." + host

default:
    @just --list

fmt:
    nixpkgs-fmt flake.nix nix/**/*.nix

check:
    nix flake check --impure --no-build --no-write-lock-file

eval:
    nix eval --impure --no-write-lock-file {{system}}.config.system.build.toplevel.drvPath

dry-run:
    nix build --impure --dry-run --no-write-lock-file {{system}}.config.system.build.toplevel

build:
    nix build --impure {{system}}.config.system.build.toplevel

switch:
    darwin-rebuild switch --impure --flake {{flake}}

update:
    nix flake update

# zj-pane/mode.js を正として、ほかの zj-*/mode.js に配る。
# Herdr は mod 外への import を拒否するため、各 mod に同じファイルを置いている。
herdr-sync:
    @for d in herdr-app/mods/zj-*/; do [[ "$d" == */zj-pane/ ]] || command cp herdr-app/mods/zj-pane/mode.js "$d"mode.js; done
    @md5 -q herdr-app/mods/zj-*/mode.js | sort -u | wc -l | grep -qx ' *1' && echo "synced: $(ls -d herdr-app/mods/zj-*/ | wc -l | tr -d ' ') mods"
