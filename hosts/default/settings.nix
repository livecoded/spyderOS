{ config, pkgs, ... }:
let spyderos = config.spyderos;
in
{
  spyderos.user.name = "spyder";

}
