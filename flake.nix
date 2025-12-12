{
  inputs = {
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.simpleFlake {
      inherit self nixpkgs;
      name = "cs-aidr-azure-api-management";
      shell = {pkgs ? import <nixpkgs>}:
        pkgs.mkShellNoCC {
          packages = with pkgs; [
            libxml2
          ];

          env = {};

          shellHook = '''';
        };
    };
}
