{ inputs, lib, config, pkgs, ...}:

let
  cfg = config.may.programs.luciole;
in {
  imports = [
    inputs.luciole.homeModules.default
  ];

  config = lib.mkIf cfg.enable {
    programs.luciole = {
      enable = true;
      settings = {
        browser = {
          view_mode = "miller";
          show_hidden = true;
          always_show_full_path = true;
          show_recent = false;
          remember_recent = false;
          time_format = "12h";
        };
      };
    };
  };
}