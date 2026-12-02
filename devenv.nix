{ pkgs, lib, inputs ? {}, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  mv = inputs.multiverse.multiverse.${system}.at "d5cc6833999746cffdfe0598f7bc801a57b887a9";
  rn = inputs.roger-navelsaker.nixpkgs.${system};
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
    rn.antigravity
    rn.claude-code
    rn.codex
    rn.cloudflare-cli
  ];

  scripts = {
    dx.exec = ''exec direnv exec "$PWD" "$@"'';
    ml.exec = ''exec mulch "$@"'';
    sd.exec = ''exec seeds "$@"'';
    pi.exec = ''exec pi-coding-agent "$@"'';
    cc.exec = ''exec claude --dangerously-skip-permissions "$@"'';
    cod.exec = ''exec codex --dangerously-bypass-approvals-and-sandbox "$@"'';
    agy.exec = ''exec antigravity --dangerously-skip-permissions "$@"'';
  };

  env.REPOS_ROOT = lib.mkDefault "/workspace";

  enterShell = ''
    export PATH="$REPOS_ROOT/scripts/main:$REPOS_ROOT/scripts:$PATH"
  '';
}
