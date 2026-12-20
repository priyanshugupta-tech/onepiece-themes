-- Bottom-Left Greeting & Date Widget
conky.config = {
    alignment = 'bottom_left',
    gap_x = 32,
    gap_y = 78,
    minimum_width = 540,
    maximum_width = 760,
    background = false,
    update_interval = 60.0,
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
    font = 'Ubuntu:size=13',
};

conky.text = [[
${color2}${font Ubuntu:size=13}Hi ${user_names}, today is${font}${color}
${voffset 4}${color1}${font Ubuntu:bold:size=42}${time %A}${font}${color}
${voffset 6}${font Ubuntu:size=15}${time %d %B %Y}${font}
${voffset 8}${color2}${font Ubuntu:italic:size=11.5}"__THEME_QUOTE__"${font}${color}
]];
