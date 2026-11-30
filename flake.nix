{
  description = "A one-click flake for playing AM2R";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      am2r-zip = pkgs.requireFile {
        name = "AM2R_11.zip";
        hash = "sha256-+j0JMbr4shi2qLTOnrjhjKEeFCw08LQE1AXYMA7w+kw=";
        message = ''
          This flake requires you to manually provide the AM2R_11.zip file.
          You need to add the file to the nix-store using the following command:
            nix store add --mode flat AM2R_11.zip
          If you provided the correct file, then the resulting store path should be
            /nix/store/f6w2n65apa204ymxc1hlzc41mjav7cwk-AM2R_11.zip
          If you got a different store path, but are confident that you had the correct file, then you can change the hash manually in the flake.nix file.
          To find the correct hash, you can use the command
            nix hash file AM2R_11.zip
        '';
      };

      am2r-autopatcher-src = pkgs.fetchFromGitHub {
        owner = "AM2R-Community-Developers";
        repo = "AM2R-Autopatcher-Linux";
        rev = "Patchdata-v41";
        hash = "sha256-zba8B8OvlmS/IeXwX3JVcXhbHHi46eHiq21H6lpi8SA=";
      };

      am2r-files = pkgs.callPackage ./am2r-files.nix { inherit (inputs.self.packages.${system}) am2r-zip am2r-autopatcher-src; };
      am2r-run = pkgs.callPackage ./am2r-run.nix { };
      am2r = pkgs.callPackage ./am2r-bin.nix { inherit (inputs.self.packages.${system}) am2r-autopatcher-src am2r-files am2r-run; };
      default = inputs.self.packages.${system}.am2r;
    }) inputs.nixpkgs.legacyPackages;

    devShells = builtins.mapAttrs (system: pkgs: {
      default = pkgs.callPackage ./devshell.nix { inherit (inputs.self.packages.${system}) am2r-autopatcher-src; };
    }) inputs.nixpkgs.legacyPackages;
  };
}
