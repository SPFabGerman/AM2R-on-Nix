# AM2R on Nix

This is an easy to use and instantly-ready flake for playing AM2R on NixOS, or any other system that has Nix installed.
While trying to play the game myself, I had a lot of trouble getting it to run on NixOS, in part because of outdated or missing documentation.
So I made this flake to automate the process and hopefully also help other people that have similar issues.
The flake takes care of downloading the correct dependencies, patching the game and setting up the correct environment for you to play fully automatically.
All you have to do is provide the original game zip.
And because of the reproducible nature of Nix, the flake will continue to work, even as libraries and other dependencies of your system update!

## Installing and running the game

1. Get the `AM2R_11.zip` file and add it to the Nix-Store:
```sh
nix store add --mode flat AM2R_11.zip
```
2. Build and install the flake into your user profile:
```sh
nix profile add --impure github:SPFabGerman/AM2R-on-Nix
```
3. Start the game from your application menu or run `am2r` in a shell. Enjoy!


If you don't want to install the game into your user profile, then you can also just run it directly with
```sh
nix run --impure github:SPFabGerman/AM2R-on-Nix
```
But note that if you have automatic garbage collection enabled on your system, then this flake might be eventually removed from the Nix-Store.
In that case you have to repeat the above instructions.
You can work around that by generating a `result` symlink with
```sh
nix build --impure github:SPFabGerman/AM2R-on-Nix
```

### Notes on global and declarative installations

If you use flakes to manage your NixOS configuration or use HomeManager, then you can easily add this flake as an input and install AM2R declaratively.
However, keep in mind that this flake is dependent on you manually providing the `AM2R_11.zip` file.
Thus, adding it declaratively makes your system configuration impure and only allows rebuilds of your configuration on systems where the AM2R-zip is present in the Nix-Store.
Generally speaking, I would recommend against declarative installations of this flake.

### Manual patching

Alternatively, if you prefer a more manual process (for example if you want to install additional mods), this flake also supplies a development shell you can use:
```sh
nix develop github:SPFabGerman/AM2R-on-Nix
```
It sets up all required dependencies and libraries to both patch and run the game yourself with the [AM2R Autopatcher](https://github.com/AM2R-Community-Developers/AM2R-Autopatcher-Linux).
You do not need to use `steam-run` to launch the game.
(Currently you cannot create or run the AppImage version.
Please create a native version of the game instead.
To do this, run `./patcher.sh -z [PATHTOZIP] [-m]`.)

## Known issues

I couldn't get controller support working.
I don't know if this is an issue with AM2R itself not properly recognizing my controller, the Linux port or the fact that the game is run in a container.
Any fixes or other recommendations would be appreciated.

## Related resources

These resources have helped in the development of this flake and may be of further interest:
- Some parts of the nix files were inspired by the [AM2RLauncher Nixpkgs derivation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/am/am2rlauncher/package.nix) (particularly the `am2r-run` part).
- The patching itself is done by the [AM2R Autopatcher](https://github.com/AM2R-Community-Developers/AM2R-Autopatcher-Linux).
