{
  config,
  inputs,
  lib,
  ...
}:

let
  cfg = config.modules.desktop.cosmic;
in
{
  # Only declares `programs.cosmic-ext-nightlight`; enabled below with COSMIC.
  imports = [ inputs.cosmic-ext-nightlight.nixosModules.default ];

  options.modules.desktop.cosmic.enable = lib.mkEnableOption "the COSMIC desktop";

  config = lib.mkIf cfg.enable {
    services.desktopManager.cosmic.enable = true;
    services.system76-scheduler.enable = true;
    environment.sessionVariables.COSMIC_DATA_CONTROL_ENABLED = 1;

    # Temporary: COSMIC has no night light of its own yet. See TODO.md.
    programs.cosmic-ext-nightlight.enable = true;
  };
}
