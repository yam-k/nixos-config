{

  description = "my nixos settings";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs = inputs:
  {
    nixosConfigurations = {
      "desktop" = inputs.nixpkgs.lib.nixosSystem {
        modules = [
          ./configuration.nix
          ./desktop/hardware-configuration.nix
          ./desktop/extra-configuration.nix
        ];
      };
      "umpc" = inputs.nixpkgs.lib.nixosSystem {
        modules = [
          ./configuration.nix
          ./umpc/hardware-configuration.nix
          ./umpc/extra-configuration.nix
        ];
      };
    };
  };

}
