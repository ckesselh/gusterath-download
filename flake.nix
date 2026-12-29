{
  description = "Guster-Rad: the released game for Linux (x86_64)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;
      system = "x86_64-linux";
      # The game is free to play but not open source, so its license is unfree; this flake's own package set allows just
      # the game. The overlay follows the consumer's allowUnfree.
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfreePredicate = pkg: lib.hasPrefix "guster-rad" (lib.getName pkg);
      };
    in
    {
      packages.${system} = rec {
        guster-rad = pkgs.callPackage ./package.nix { };
        default = guster-rad;
      };

      overlays.default = final: _prev: {
        guster-rad = final.callPackage ./package.nix { };
      };
    };
}
