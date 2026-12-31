{ pkgs ? import <nixpkgs> { } }:

{
  loadcap = pkgs.callPackage ./pkgs/loadcap { };
}
