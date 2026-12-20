{
  description = "Atividade avaliativa de Circuitos Elétricos I.";
  inputs.nixpkgs.url = "nixpkgs/master";
  outputs =
    {
      nixpkgs,
      self,
      ...
    }:
    let
      inherit (nixpkgs) lib;
      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              uv
              quarto
              zizmor
            ];
          };
        }
      );
      formatter = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        pkgs.treefmt.withConfig {
          settings.formatter = {
            nixfmt-tree = {
              command = lib.getExe pkgs.nixfmt;
              includes = [ "*.nix" ];
            };
          };
        }
      );
    };
}
