{ pkgs, lib, inputs ? {}, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  mv = inputs.multiverse.multiverse.${system}.at "d5cc6833999746cffdfe0598f7bc801a57b887a9";
  # Store-index fakes expose `.out` as a string; devenv needs a set. Aliases (.pi, .cc, ...) live on `.original`.
  fix = p: p // { out = p; };
  rn = lib.mapAttrs (_: fix) inputs.roger-navelsaker.nixpkgs.${system};
in
{
  packages = [
    mv.bun
    mv.direnv
    mv.git
    mv.github-cli
    mv.jq
    mv.nushell
    mv.ripgrep
    mv.worktrunk
    rn.browser-cli
    rn.canopy
    rn.flyscrape
    rn.linehash
    rn.mulch
    rn.seeds
    rn.pi-coding-agent
    rn.pi-coding-agent.original.pi
    rn.antigravity
    rn.antigravity.original.agy
    rn.claude-code
    rn.claude-code.original.cc
    rn.codex
    rn.codex.original.cod
    rn.cloudflare-cli
  ];

  scripts = {
    dx.exec = ''exec direnv exec "$PWD" "$@"'';
    ml.exec = ''exec mulch "$@"'';
    sd.exec = ''exec seeds "$@"'';
  };

  env.REPOS_ROOT = lib.mkDefault "/workspace";

  enterShell = ''
    export PATH="$REPOS_ROOT/scripts/main:$REPOS_ROOT/scripts:$PATH"
  '';
}
