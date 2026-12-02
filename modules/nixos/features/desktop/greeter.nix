{ config, lib, ... }:

let
  desktop = config.modules.desktop;
  cfg = desktop.greeter;
in
{
  # The login screen for every desktop session. Only one display manager can
  # run, and each one lists all installed sessions.
  options.modules.desktop.greeter = lib.mkOption {
    type = lib.types.nullOr (
      lib.types.enum [
        "cosmic-greeter"
      ]
    );
    default = if desktop.cosmic.enable then "cosmic-greeter" else null;
    defaultText = lib.literalMD "COSMIC's greeter when COSMIC is enabled; `null` without a desktop";
    description = "Display manager that shows the login screen, or `null` for none.";
  };

  config = lib.mkIf (cfg != null) {
    services.displayManager.cosmic-greeter.enable = cfg == "cosmic-greeter";
  };
}
