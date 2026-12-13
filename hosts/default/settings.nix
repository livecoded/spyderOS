{ config, pkgs, ... }:
let spyderos = config.spyderos
in
{
  spyderos.enable = true
}
