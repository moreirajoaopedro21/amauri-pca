{ pkgs ? import <nixpkgs> {} }:
let
  tex = pkgs.texlive.combine {
    inherit (pkgs.texlive) scheme-basic beamer collection-latexrecommended;
  };
in
pkgs.mkShell {
  packages = [ tex ];
}
