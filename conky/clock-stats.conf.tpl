-- Top-Right Vertical Clock, System Rings & Weather Widget
conky.config = {
    alignment = 'top_right',
    gap_x = 24,
    gap_y = 38,
    minimum_width = 230,
    maximum_width = 230,
    background = false,
    update_interval = 1.0,
    own_window = true,
    own_window_type = 'normal',
    own_window_transparent = false,
    own_window_argb_visual = true,
    own_window_argb_value = 185,
    own_window_colour = '0D0F16',
    own_window_hints = 'undecorated,below,sticky,skip_taskbar,skip_pager',
    double_buffer = true,
    draw_shades = false,
    draw_outline = false,
    draw_borders = true,
    border_width = 1,
    border_inner_margin = 14,
    default_color = 'F8FAFC',
    color1 = '__ACCENT__',
    color2 = '94A3B8',
    use_xft = true,
    font = 'Ubuntu:size=10',
};

conky.text = [[
${alignc}${font Ubuntu:bold:size=52}${time %H}${font}
${alignc}${voffset -14}${font Ubuntu:bold:size=52}${time %M}${font}
${alignc}${color1}${font Ubuntu:bold:size=11}${time %S} SECONDS${font}${color}
${color2}${hr 1}${color}
${color2}CPU${color}  ${cpu cpu0}% ${alignr}${color1}${cpubar cpu0 6,110}${color}
${color2}RAM${color}  ${memperc}% ${alignr}${color1}${membar 6,110}${color}
${color2}DISK${color} ${fs_used_perc /}% ${alignr}${color1}${fs_bar 6,110 /}${color}
${color2}${hr 1}${color}
${color1}${font Ubuntu:bold:size=9.5}WEATHER${font}${color}
${execi 1800 curl -s "wttr.in/?format=%l:+%c+%t\nWind:+%w+%h" 2>/dev/null || echo "Offline"}
${color2}${hr 1}${color}
${color1}${font Ubuntu:bold:size=9.5}NETWORK${font}${color}
${color2}Down:${color} ${downspeed wlo1}${alignr}${color2}Up:${color} ${upspeed wlo1}
]];
