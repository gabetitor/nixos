{
  config,
  ...
}:
{
  programs.librepods.enable = true;

  ${config.home.username}.extraGroups = ["librepods"];
}
