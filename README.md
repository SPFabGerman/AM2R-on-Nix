# AM2R on Nix

This is an easy to use and instantly-ready flake for playing AM2R on NixOS, or any other system that has Nix installed.
While trying to play the game myself, I had a lot of trouble getting it to run on NixOS, in part because of outdated or missing documentation for NixOS.
So I made this flake to automate the process and hopefully also help other people that have similar issues.
The flake takes care of downloading the correct dependencies, patching the game and setting up the correct environment for you to play fully automatically.
All you have to do is provide the original game zip.
And because of the reproducible nature of Nix, the flake will continue to work, even as libraries and other dependencies of your system update!

## Usage

1. Get the `AM2R_11.zip` file and add it to the Nix-Store:
```sh
nix store add --mode flat AM2R_11.zip
```
2. Build the flake and run the game:
```sh
nix run --impure github:SPFabGerman/AM2R-on-Nix
```
3. Enjoy!


Note that if you have automatic garbage collection enabled, then you might want to prevent garbage collection of this flake by generating a `result` symlink with 
```sh
nix build --impure github:SPFabGerman/AM2R-on-Nix
```

Alternatively, if you prefer a more manual process (for example if you want to install additional mods), this flake also supplies a development shell you can use:
```sh
nix develop github:SPFabGerman/AM2R-on-Nix
```
It sets up all required dependencies and libraries to both patch and run the game yourself with the [AM2R Autopatcher](https://github.com/AM2R-Community-Developers/AM2R-Autopatcher-Linux).
You do not need to use `steam-run` to launch the game.
(Currently you cannot create or run the AppImage version.
Please instead create a native version of the game.
To do this, run `./patcher.sh -z [PATHTOZIP] [-m]`.)

## Notes on global installations

If you use flakes to manage your NixOS system, then you can easily add this flake as an input and install AM2R globally.
However, keep in mind that this flake is dependent on you manually providing the `AM2R_11.zip` file.
Thus, it makes your system configuration impure and only allows rebuilds of your configuration on systems where this file is present in the Nix-Store.
Generally speaking, I would recommend against global installations of this flake.

## Known issues

I couldn't get controller support working.
I don't know if this is an issue with AM2R itself not properly recognizing my controller, the Linux port or the fact that the game is run in a container.
Any fixes or other recommendations would be appreciated.

## Related Resources

These resources have helped in the development of this flake and may be of further interest:
- Some parts of the nix files were inspired by the [AM2RLauncher Nixpkgs derivation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/am/am2rlauncher/package.nix) (particularly the `am2r-run` part).
- The patching itself is done by the [AM2R Autopatcher](https://github.com/AM2R-Community-Developers/AM2R-Autopatcher-Linux).
