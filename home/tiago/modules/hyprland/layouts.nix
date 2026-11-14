{
  wayland.windowManager.hyprland.settings.config = {
    general.layout = "dwindle";

    dwindle = {
      force_split = 2;
      preserve_split = false;
    };
  };

  # Replaces the deprecated dwindle.special_scale_factor = 0.9: shrink
  # special workspaces by ~5% per side (1920x1080) through gaps instead.
  wayland.windowManager.hyprland.settings.workspace_rule = [
    {
      workspace = "s[true]";
      gaps_out = {
        top = 54;
        right = 96;
        bottom = 54;
        left = 96;
      };
    }
  ];
}
