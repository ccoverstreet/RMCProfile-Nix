# Nix Flake for RMCProfile 6.7.9

This is a basic flake for running the RMCProfile 6.7.9 shell and subcommands. I have not tested all subcommands, but `rmcprofile`, `gaussdist`, `thermal_ellipsoid`, and `rmcplot` work. I am on a Nix kick right now and have been making flakes for various programs I use.

## Usage

`nix run github:ccoverstreet/RMCProfile-Nix`: starts shell

`nix run github:ccoverstreet/RMCProfile-Nix -- rmcprofile`: starts and immediately runs the rmcprofile command (works for all subcommands)
