{
  description = "Portable rosestack OpenCode configuration for Home Manager";

  inputs.icm = {
    url = "github:Siegema/icm-architect/8bc2f5610d3843b3ffa31a142effe6b6337fef3c";
    flake = false;
  };

  outputs =
    { icm, ... }:
    let
      opencode = import ./nix/home-manager.nix { inherit icm; };
    in
    {
      homeManagerModules = {
        default = opencode;
        inherit opencode;
      };
    };
}
