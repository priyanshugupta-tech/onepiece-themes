-- Top-Left System Info & Top Processes Widget
conky.config = {
    alignment = 'top_left',
    gap_x = 24,
    gap_y = 38,
    minimum_width = 290,
    maximum_width = 290,
    background = false,
    update_interval = 5.0,
    total_run_times = 0,
    own_window = true,
    own_window_type = 'normal',
    own_window_transparent = false,
    own_window_argb_visual = true,
    own_window_argb_value = 195,
    own_window_colour = '0D0F16',
    own_window_hints = 'undecorated,below,sticky,skip_taskbar,skip_pager',
    double_buffer = true,
    draw_shades = false,
    draw_outline = false,
    draw_borders = true,
    border_width = 1,
    border_inner_margin = 12,
    default_color = 'E2E8F0',
    color1 = '__ACCENT__',
    color2 = '94A3B8',
    use_xft = true,
    font = 'Ubuntu Mono:size=9.5',
    cpu_avg_samples = 2,
    net_avg_samples = 2,
};

conky.text = [[
${color1}${font Ubuntu Mono:bold:size=10}__THEME_SYMBOL__ __THEME_NAME__${font}${color}
${color2}${hr 1}${color}
${color2}Uptime:${color}    ${alignr}${uptime_short}
${color2}CPU Freq:${color}  ${alignr}${freq_g} GHz
${color2}CPU Usage:${color} ${cpu cpu0}% ${alignr}${cpubar cpu0 6,130}
${color2}RAM:${color}       ${mem} / ${memmax} ${alignr}${memperc}%
${color1}${membar 5}${color}
${color2}Swap:${color}      ${swap} / ${swapmax} ${alignr}${swapperc}%
${color2}Disk (/):${color}  ${fs_used /} / ${fs_size /} ${alignr}${fs_used_perc /}%
${color1}${fs_bar 5 /}${color}
${color2}${hr 1}${color}
${color1}Process${alignr}PID     CPU%   MEM%${color}
${top name 1}${alignr}${top pid 1}  ${top cpu 1}  ${top mem 1}
${top name 2}${alignr}${top pid 2}  ${top cpu 2}  ${top mem 2}
${top name 3}${alignr}${top pid 3}  ${top cpu 3}  ${top mem 3}
${top name 4}${alignr}${top pid 4}  ${top cpu 4}  ${top mem 4}
]];
