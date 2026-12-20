-- Bottom-Left Greeting & Date Widget
conky.config = {
    alignment = 'bottom_left',
    gap_x = 28,
    gap_y = 76,
    minimum_width = 420,
    maximum_width = 520,
    background = false,
    update_interval = 30.0,
    own_window = true,
    own_window_type = 'normal',
    own_window_transparent = true,
    own_window_argb_visual = true,
    own_window_hints = 'undecorated,below,sticky,skip_taskbar,skip_pager',
    double_buffer = true,
    draw_shades = true,
    default_shade_color = '000000',
    draw_outline = false,
    draw_borders = false,
    default_color = 'F8FAFC',
    color1 = '__ACCENT__',
    color2 = 'CBD5E1',
    use_xft = true,
    font = 'Ubuntu:size=11',
};

conky.text = [[
${color2}Hi ${user_names}, today is${color}
${color1}${font Ubuntu:bold:size=34}${time %A}${font}${color}
${font Ubuntu:size=12}${time %d %B %Y}${font}
${color2}${font Ubuntu:italic:size=9.5}"__THEME_QUOTE__"${font}${color}
]];
