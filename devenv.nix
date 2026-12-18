{ config, pkgs, lib, inputs ? {}, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  mv = inputs.multiverse.multiverse.${system}.at "d5cc6833999746cffdfe0598f7bc801a57b887a9";
  rn = inputs.roger-navelsaker.nixpkgs.${system};
  gristCli = lib.optionals (system == "x86_64-linux") [
    rn.grist-cli
    rn.hevy-cli
    rn.strava-cli
  ];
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
    rn.gh-ops
    rn.wt-ops
    rn.orca-ops
  ] ++ gristCli;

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

  # Explicit compiler env: `cc` is a devenv script alias, so resolve gcc by store path instead.
  env.CC = lib.mkDefault "${pkgs.gcc}/bin/gcc";
  env.CXX = lib.mkDefault "${pkgs.gcc}/bin/g++";
  env.CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER = lib.mkDefault "${pkgs.gcc}/bin/gcc";

  # stdenv's cc-wrapper setup hook exports CC=gcc / CXX=g++ after `env` is applied,
  # so re-export the resolved values here.
  enterShell = ''
    export CC=${lib.escapeShellArg config.env.CC}
    export CXX=${lib.escapeShellArg config.env.CXX}
    export PATH="$REPOS_ROOT/scripts/main:$REPOS_ROOT/scripts:$PATH"
  '';
}
