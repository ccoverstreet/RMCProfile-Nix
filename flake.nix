{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = { self, nixpkgs }:
  let 
    x86_64-linux = import ./x86_64-linux.nix;
    x86_64-linux-gpu = import ./x86_64-linux-gpu.nix;
  in
  {
    packages."x86_64-linux" = {
      default = x86_64-linux { nixpkgs = nixpkgs; };
      x86_64-linux = x86_64-linux { nixpkgs = nixpkgs; };
      x86_64-linux-gpu = x86_64-linux-gpu { nixpkgs = nixpkgs; };
    };
  };
}
