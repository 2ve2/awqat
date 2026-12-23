{
  description = "Awqat development shell: Luau tooling and Noctalia's plugin linter";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            pkgs.just
            pkgs.luau
            pkgs.luau-lsp
            pkgs.stylua
            pkgs.python3
            # `noctalia plugins lint` checks the manifest with the shell's own parser.
            pkgs.noctalia
          ];
        };
      });
    };
}
