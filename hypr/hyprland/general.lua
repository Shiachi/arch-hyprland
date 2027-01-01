-- General y entrada
hl.config({
    input = {
        kb_layout = "us",
        accel_profile = "flat",
        force_no_accel = 1,
        scroll_method = "on_button_down",
        follow_mouse = 1,
        sensitivity = 0,
    },

    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
        animate_manual_resizes = false,
        animate_mouse_windowdragging = false,
        enable_swallow = false,
        swallow_regex = "(kitty)",
        on_focus_under_fullscreen = 2,
        allow_session_lock_restore = true,
        session_lock_xray = true,
        initial_workspace_tracking = true,
        focus_on_activate = true,
    },

    debug = {
        disable_logs = false,
    },
})
