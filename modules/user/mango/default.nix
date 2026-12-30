{
  config,
  inputs,
  lib,
  ...
}: let
  cfg = config.userSettings.mango;
in {
  options.userSettings.mango = {
    enable = lib.mkEnableOption "Enable mango";
  };
  imports = [
    inputs.mango.hmModules.mango
  ];

  config = lib.mkIf cfg.enable {
    wayland.windowManager.mango = {
      enable = true;

      autostart_sh = "
             wlsunset -l 48.8666 -L 2.33 -t 4201 -T 6000 &
             awww-daemon &
             wl-paste --type text --watch cliphist store &
             wl-paste --type image --watch cliphist store
      ";
      settings = {
        # Window effect
        blur = 1;
        blur_layer = 0;
        blur_optimized = 1;
        blur_params_num_passes = 2;
        blur_params_radius = 4;
        blur_params_noise = 0.02;
        blur_params_brightness = 0.9;
        blur_params_contrast = 0.9;
        blur_params_saturation = 1.2;

        shadows = 1;
        layer_shadows = 1;
        shadow_only_floating = 1;
        shadows_size = 10;
        shadows_blur = 15;
        shadows_position_x = 0;
        shadows_position_y = 0;
        shadows_color = "0x000000ff";

        border_radius = 4;
        no_radius_when_single = 0;
        focused_opacity = 1.0;
        unfocused_opacity = 1.0;

        # Dessine une couche translucide sur le contenu d’une fenêtre, afin qu’elle puisse être ombrée sans modifier l’opacité de l’application elle-même.;
        dim_enable = 1;
        dim_focused_color = "0x00000000";
        dim_unfocused_color = "0x00000055";

        # Animation Configuration(support type:zoom,slide);
        # tag_animation_direction: 1-horizontal,0-vertical;
        animations = 1;
        layer_animations = 1;
        animation_type_open = "slide";
        animation_type_close = "slide";
        animation_fade_in = 1;
        animation_fade_out = 1;
        tag_animation_direction = 1;
        zoom_initial_ratio = 0.4;
        zoom_end_ratio = 0.8;
        fade_in_begin_opacity = 0.5;
        fade_out_begin_opacity = 0.8;
        animation_duration_move = 500;
        animation_duration_open = 400;
        animation_duration_tag = 350;
        animation_duration_close = 800;
        animation_duration_focus = 0;
        animation_curve_open = "0.46,1.0,0.29,1";
        animation_curve_move = "0.46,1.0,0.29,1";
        animation_curve_tag = "0.46,1.0,0.29,1";
        animation_curve_close = "0.08,0.92,0,1";
        animation_curve_focus = "0.46,1.0,0.29,1";
        animation_curve_opacity_fade_out = "0.5,0.5,0.5,0.5";
        animation_curve_opacity_fade_in = "0.46,1.0,0.29,1";

        # Scroller Layout Setting;
        scroller_structs = 20;
        scroller_default_proportion = 0.85;
        scroller_focus_center = 1;
        scroller_prefer_center = 0;
        edge_scroller_pointer_focus = 1;
        edge_scroller_focus_allow_speed = 0.0;
        scroller_default_proportion_single = 1.0;
        scroller_proportion_preset = "0.5,0.8,1.0";

        # Master-Stack Layout Setting (pour tile et center_tile);
        new_is_master = 0;
        default_master_factor = 0.60;
        default_master_count = 1;
        tag_num = 9;
        smart_gaps = 0;

        # Dwindle Layout Setting;
        dwindle_smart_split = 0;
        dwindle_drop_simple_split = 1;
        dwindle_manual_split = 0;
        dwindle_horizontal_split = 1;
        dwindle_vertical_split = 1;
        dwindle_preserve_split = 0;

        # Monocle Layout Setting;
        monocle_tab_mode = 1;
        monocle_no_border = 0;
        monocle_no_gap = 0;
        monocle_no_radius = 0;

        tab_bar_decorate_font_desc = "JetBrainsMono Nerd Font 10";
        tab_bar_decorate_border_width = 1;
        tab_bar_decorate_corner_radius = 2;
        tab_bar_decorate_padding_x = 6;
        tab_bar_decorate_padding_y = 2;
        tab_bar_decorate_fg_color = "0xc0caf5ff";
        tab_bar_decorate_bg_color = "0x1d2021ff";
        tab_bar_decorate_focus_fg_color = "0x1d2021ff";
        tab_bar_decorate_focus_bg_color = "0xcecc6acc";
        tab_bar_decorate_border_color = "0x3b4261ff";

        # Deck Layout Setting;
        deck_tab_mode = 1;

        # === Overview Setting ===;

        # Activation de la hotarea pour ouvrir l'overview à la souris;
        enable_hotarea = 1;
        hotarea_size = 10;
        # Coin déclencheur;
        # 0 = haut gauche;
        # 1 = haut droit;
        # 2 = bas gauche;
        # 3 = bas droit;
        hotarea_corner = 2;
        hotarea_disable_on_fullscreen = 1;

        overview_gap_inner = 5;
        overview_gap_outer = 30;
        overcircle_center_ratio = 0.5;
        title_message_bar_height = 52;
        title_message_bar_gap = 20;

        # Misc;
        no_border_when_single = 0;
        axis_bind_apply_timeout = 100;
        focus_on_activate = 1;
        idle_inhibit_ignore_visible = 0;
        idle_inhibit_when_fullscreen = 0;
        sloppy_focus = 1;
        warp_cursor = 1;
        focus_cross_monitor = 0;
        focus_direction_only_zone_overlap = 1;
        focus_cross_tag = 0;
        enable_floating_snap = 0;
        snap_distance = 30;
        float_full_to_top = 0;
        cursor_size = 24;
        drag_tile_to_tile = 1;
        #drag_tile_small=1;

        # keyboard;
        repeat_rate = 25;
        repeat_delay = 600;
        numlock_on = 0;
        xkb_rules_layout = "fr";

        # Trackpad;
        # need relogin to make it apply;
        disable_trackpad = 0;
        tap_to_click = 1;
        tap_and_drag = 1;
        drag_lock = 1;
        trackpad_natural_scrolling = 0;
        trackpad_disable_while_typing = 1;
        trackpad_left_handed = 0;
        trackpad_middle_button_emulation = 0;
        swipe_min_threshold = 1;

        # mouse;
        # need relogin to make it apply;
        mouse_natural_scrolling = 0;

        # Appearance;
        gap_inner_horizontal = 5;
        gap_inner_vertical = 5;
        gap_outer_horizontal = 10;
        gap_outer_vertical = 10;
        scratchpad_width_ratio = 0.8;
        scratchpad_height_ratio = 0.9;
        border_px = 2;

        root_color = "0x201b14ff";
        # bordure des fenêtres inactives;
        border_color = "0x444444ff";
        # bordure de la fenêtre active;
        focus_color = "0x7b7bf4bf";

        drop_color = "0x8FBA7C55";
        split_color = "0xEB441EFF";
        maximized_screen_color = "0x89aa61ff";
        urgent_color = "0xad401fff";
        scratchpad_color = "0x516c93ff";
        global_color = "0xb153a7ff";
        overlay_color = "0x14a57cff";

        # layout support:;
        # tile,scroller,grid,deck,monocle,center_tile,vertical_tile,vertical_scroller;
        tag_rule = [
          "id:0,layout_name:tile"
          "id:1,layout_name:tile"
          "id:2,layout_name:scroller"
          "id:3,layout_name:monocle"
          "id:4,layout_name:vertical_scroller"
          "id:5,layout_name:scroller"
          "id:6,layout_name:tile"
          "id:7,layout_name:tile"
          "id:8,layout_name:scroller"
          "id:9,layout_name:tile"
        ];

        # === Mouse Button Bindings ===;
        # btn_left and btn_right can't bind none mod key;
        mousebind = [
          "SUPER,btn_left,moveresize,curmove"
          "SUPER,btn_middle,togglemaximizescreen,0"
          "SUPER,btn_right,moveresize,curresize"
        ];

        # Axis Bindings (navigue dans tag avec la souris);
        #axisbind=SUPER,UP,viewtoleft_have_client;
        #axisbind=SUPER,DOWN,viewtoright_have_client;

        # === layer rule ===;
        # animation type : slide, zoom, fade, none;
        layer_rule = [
          "animation_type_open:zoom,layer_name:rofi"
          "animation_type_close:fade,layer_name:rofi"
        ];

        # === Special Workspace ===;
        # Appearance;
        special_dim = 0.35;

        # Gaps;
        special_gap_inner_horizontal = 10;
        special_gap_inner_vertical = 10;
        special_gap_outer_horizontal = 60;
        special_gap_outer_vertical = 50;

        # Multi-monitor;
        special_tag_cross_monitor = 0;

        # Applications;
        #window_rule=tags:0,app_id:thunar;
        window_rule = [
          "tags:0,app_id:foot"
          "is_named_scratchpad:1,width:1000,height:850,app_id:btop"
          "is_named_scratchpad:1,width:300,height:300,app_id:speedcrunch"
          "tags:3,app_id:brave-browser"
        ];

        bind = [
          #: Aide-mémoire des raccourcis
          #"SUPER,a,spawn,~/.dotfiles/rofi/scripts/rofi-keybinds.sh"
          # revoir le script"

          # === Lanceur d'appli ===

          #: Capture écran
          #"NONE,Print,spawn,/home/denis/.config/mango/scripts/snip.sh"
          #: Calculatrice
          "SUPER+SHIFT,c,toggle_named_scratchpad,speedcrunch,none,speedcrunch"
          #: Thunar (fichiers)
          #"SUPER,f,spawn,thunar"
          #: Color picker
          "SUPER,c,spawn,hyprpicker -a"
          #: Rofi color tool
          #"SUPER,o,spawn,~/.config/rofi/scripts/rofi-color/rofi/color-tool-rofi.sh"

          #: Skitty note
          #"SUPER+SHIFT,s,spawn,~/.dotfiles/scripts/skitty-note.sh"
          #: Rofi emoji
          "SUPER,e,spawn,rofimoji --hidden-descriptions --selector-args='-theme ~/.config/rofi/emoji-theme.rasi'"

          #: Cliphist
          "SUPER,v,spawn,bash -c 'cliphist list | head -n 30 | rofi -dmenu -display-columns 2 -theme ~/.config/rofi/cliphist.rasi | cliphist decode | wl-copy'"
          #: Cliphist image
          "SUPER+SHIFT,v,spawn,bash -c 'rofi -modi clipboard:~/.local/bin/cliphist-rofi-img -show clipboard -show-icons -theme ~/.config/rofi/cliphist-img.rasi '"

          #: Change Wallpaper
          "SUPER,w,spawn,~/.dotfiles/rofi/scripts/wallpaper.sh"
          #: Random change Wallpaper
          "SUPER+SHIFT,w,spawn,~/.dotfiles/rofi/scripts/wallpaper.sh --random"

          #: btop
          "SUPER+CTRL,b,toggle_named_scratchpad,btop,none,kitty --class btop -e btop"

          #: rofi-network
          "SUPER+CTRL,n,spawn, ~/.config/rofi/scripts/rofi-net/rofi-net"

          #: rofi-pomodororo
          "SUPER,p,spawn,~/.config/rofi/scripts/rofi-pomodoro.sh"

          # === Config ===
          #: Reload config
          "SUPER+SHIFT,r,reload_config"

          # Toggle mangobar
          "SUPER+SHIFT,B,spawn_shell,if systemctl --user is-active --quiet mangobar.service; then systemctl --user stop mangobar.service; else systemctl --user start mangobar.service; fi"

          # menu and terminal
          #: rofi app
          "SUPER,r,spawn,rofi -show drun"
          #: kitty terminal
          "SUPER,Return,spawn,kitty"
          #: foot terminal
          "SUPER,t,spawn,foot"

          # exit
          #: exit mango
          "SUPER+SHIFT,e,quit"
          #: kill client
          "SUPER,q,killclient,"

          # === WINDOWS ===
          # switch window focus (mode VIM)
          #: Change focus
          "SUPER,Tab,focusstack,next"
          #: Change focus direction (fleches)
          "SUPER,h,focusdir,left"
          "SUPER,l,focusdir,right"
          "SUPER,k,focusdir,up"
          "SUPER,j,focusdir,down"

          # Exchange windows (Vim) possibilité avec move_client aussi
          #: Echange position fenetres (h,j,k,l)
          "SUPER+SHIFT,k,exchange_client,up"
          "SUPER+SHIFT,j,exchange_client,down"
          "SUPER+SHIFT,h,exchange_client,left"
          "SUPER+SHIFT,l,exchange_client,right"

          # resizewin
          #: Change taille des fenetres (h,j,k,l)
          "SUPER+ALT,k,resizewin,+0,-50"
          "SUPER+ALT,j,resizewin,+0,+50"
          "SUPER+ALT,h,resizewin,-50,+0"
          "SUPER+ALT,l,resizewin,+50,+0"

          # movewin (move floating window)
          #: Bouge les fenetres flottantes (flèches)
          "CTRL+SHIFT,k,movewin,+0,-50"
          "CTRL+SHIFT,j,movewin,+0,+50"
          "CTRL+SHIFT,h,movewin,-50,+0"
          "CTRL+SHIFT,l,movewin,+50,+0"

          # === switch window status ===
          #: Rendre la fenêtre visible sur tous les workspaces
          "SUPER,g,toggleglobal,"

          "CTRL,Tab,togglejump,"
          "ALT,t,togglefloating,"
          "ALT,a,togglemaximizescreen,"
          "ALT,f,togglefullscreen,"
          "ALT+SHIFT,f,togglefakefullscreen,"

          # envoie window dans le scratchpad et le restaure
          #: Cacher la fenêtre dans le scratchpad
          "SUPER,i,minimized,"
          #: Restaure fenetre du scratchpad
          "SUPER+SHIFT,i,restore_minimized"
          #: Toggle scratchpad (foot flottant)
          "ALT,z,toggle_scratchpad"
          #SUPER,o,toggleoverlay,

          # === LAYOUTS ===
          #: Switch layout
          "SUPER,n,switch_layout"

          # scroller layout
          #: Scroll layout: proportion 100%
          "ALT,e,set_proportion,1.0"
          #: Scroll layout: switch preset
          "ALT,x,switch_proportion_preset,"

          #dwindle layout(manual split mode)
          "alt+shift,Return,dwindle_toggle_split_direction"

          # === WORKSPACE (tag) ===
          # tag switch
          #: Workspace précédent
          "SUPER,Left,viewtoleft,0"
          #: Workspace suivant
          "SUPER,Right,viewtoright,0"
          #: Workspace précédent occupé
          "CTRL,Left,viewtoleft_have_client,0"
          #: Workspace suivant occupé
          "CTRL,Right,viewtoright_have_client,0"
          #: Envoyer la fenêtre au workspace précédent
          "CTRL+SUPER,Left,tagtoleft,0"
          #: Envoyer la fenêtre au workspace suivant
          "CTRL+SUPER,Right,tagtoright,0"

          "SUPER,1,view,1,0"
          "SUPER,2,view,2,0"
          "SUPER,3,view,3,0"
          "SUPER,4,view,4,0"
          "SUPER,5,view,5,0"
          "SUPER,6,view,6,0"
          "SUPER,7,view,7,0"
          "SUPER,8,view,8,0"
          "SUPER,9,view,9,0"

          # tag: move client to the tag and focus it
          # tagsilent: move client to the tag and not focus it
          # Alt,1,tagsilent,1
          "Alt,1,tag,1,0"
          "Alt,2,tag,2,0"
          "Alt,3,tag,3,0"
          "Alt,4,tag,4,0"
          "Alt,5,tag,5,0"
          "Alt,6,tag,6,0"
          "Alt,7,tag,7,0"
          "Alt,8,tag,8,0"
          "Alt,9,tag,9,0"

          # === MONITORS ===

          # gaps
          #: Taille gap +1
          "ALT+SHIFT,X,incgaps,1"
          #: Taille gap -1
          "ALT+SHIFT,Z,incgaps,-1"
          "ALT+SHIFT,R,togglegaps"

          # === SPECIAL WORKSPACE ===
          #: Afficher / masquer le Special Workspace
          "SUPER,s,toggle_special_tag"

          # Envoyer la fenêtre active dans le Special Workspace
          #SUPER+SHIFT,s,tag_special_tag

          # Envoyer sans changer de workspace
          "SUPER+CTRL,s,tag_special_silent"

          # =============================================================================
          # VOLUME / LUMINOSITÉ
          # =============================================================================

          # Volume
          "NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
          "NONE,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
          "NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
          "NONE,XF86AudioMicMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"

          # Luminosité
          "NONE,XF86MonBrightnessUp,spawn,brightnessctl -e4 -n2 set 5%+"
          "NONE,XF86MonBrightnessDown,spawn,brightnessctl -e4 -n2 set 5%-"

          # =============================================================================
          # PLAYERCTL
          # =============================================================================

          "NONE,XF86AudioNext,spawn,playerctl next"
          "NONE,XF86AudioPause,spawn,playerctl play-pause"
          "NONE,XF86AudioPrev,spawn,playerctl previous"
          #NONE,XF86AudioPlay,spawn,playerctl play-pause
        ];
      };
    };
  };
}
