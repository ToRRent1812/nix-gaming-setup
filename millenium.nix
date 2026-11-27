# Instalcja Millenium-Steam bez udziału Flake. Nowa wersja = podmiana rev i sha. W 26.11 millenium będzie w nixpkgs
{ config, lib, pkgs, ... }:
let
  millenniumSrc = pkgs.fetchFromGitHub {
    owner = "SteamClientHomebrew";
    repo = "Millennium";
    rev = "ac5e1ad646b1d1dd76a04aecf32d9e5e41779201";
    sha256 = "UZQSHMsAaYTcx1TDAI7FTqVRsMpB1jLBL8kYKivwbYo=";
  };

  millennium = pkgs.callPackage
    "${millenniumSrc}/packages/nix/millennium.nix"
    { millennium-src = millenniumSrc; };

  millennium-steam = pkgs.callPackage
    "${millenniumSrc}/packages/nix/steam.nix"
    { inherit millennium; };
in
{
  programs.steam.package = millennium-steam;
}
