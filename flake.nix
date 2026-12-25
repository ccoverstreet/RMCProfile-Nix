{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = { self, nixpkgs }:
  let 
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};

    unpacked = pkgs.stdenvNoCC.mkDerivation {
      pname = "rmcprofile-files";
      version = "6.7.9";

      src = pkgs.fetchurl {
        name = "RMCProfile_V6.7.9_Linux_64.tgz";
        url = "https://sourceforge.net/projects/rmcprofile/files/Version_6.7.9/RMCProfile_V6.7.9_Linux_64.tgz/download";
        hash = "sha256-04PdZT5pqiAIRILJxxWxzGSZpyD53h+O+kjBycDGF4o="; 
      };

      dontFixup = true;
      installPhase = ''
        mkdir -p $out
        cp -r . $out/
      '';
    };

    pythonenv = pkgs.python3.withPackages (p: with p; [
      matplotlib
    ]);


    rmcprofile-shell = pkgs.buildFHSEnv {
      name = "rmcprofile-shell";
      targetPkgs = p: with p; [
        fish
        libx11 zlib
        pythonenv
      ];

      runScript = pkgs.writeShellScript "rmcprofile-run" ''
        export RMCProfile_PATH=${unpacked}
        export PGPLOT_DIR="$RMCProfile_PATH/exe/libs"
        export LD_LIBRARY_PATH="$RMCProfile_PATH/exe/libs"
        export LIBRARY_PATH="$RMCProfile_PATH/exe/libs"
        export PATH="$PATH:$RMCProfile_PATH/exe"

        # "nix run . -- some_command args" runs one command
        if [ "$#" -gt 0 ]; then
          exec "$@"
        fi

        echo "Welcome to RMCProfile version 6.7.9, please use this window to run the programs"
        exec fish -C 'function fish_prompt; echo -n "RMCProfile: "(prompt_pwd)" > "; end'
        #exec bash --rcfile ${pkgs.writeText "rmcprofile-bashrc" ''
        #  [ -f ~/.bashrc ] && . ~/.bashrc
        #  PS1='RMCProfile: \W > '
        #''} -i
        '';
      };
  in
  {
    packages.${system} = {
      default = rmcprofile-shell;
    };
  };
}
