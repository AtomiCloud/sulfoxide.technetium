{ pkgs, packages }:
with packages;
{
  system = [
    atomiutils
  ];

  dev = [
    pls
    git
    doctl
  ];

  main = [
    infrautils
  ];

  lint = [
    # core
    treefmt

    # additional linters
    infisical
    infralint
  ];
}
