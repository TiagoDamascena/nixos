{
  wayland.windowManager.hyprland.settings = {
    # Rendered as Lua locals (`local mainMod = "SUPER"`), usable from binds.
    mainMod._var = "SUPER";
    terminal._var = "alacritty";
    fileManager._var = "nautilus";
    menu._var = "vicinae toggle";
    history._var = "vicinae vicinae://extensions/vicinae/clipboard/history";

    config = {
      general = {
        resize_on_border = false;
        allow_tearing = false;
      };

      misc = {
        disable_hyprland_logo = true;
        disable_splash_rendering = true;
        focus_on_activate = true;
      };

      # Don't flip the monitor into HDR when a fullscreen app asks for it:
      # the output runs 8-bit, so the switch blanks the screen and warns
      # about wide color gamut without 10-bit.
      render.cm_auto_hdr = 0;
    };

    env = [
      { _args = [ "XDG_CURRENT_DESKTOP" "Hyprland" ]; }
      { _args = [ "XDG_SESSION_TYPE" "wayland" ]; }
      { _args = [ "XDG_SESSION_DESKTOP" "Hyprland" ]; }
    ];
  };
}
