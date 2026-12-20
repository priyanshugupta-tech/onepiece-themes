-- Middle-Left Funny One Piece Wanted Bounty & Crew Status Widget
conky.config = {
    alignment = 'top_left',
    gap_x = 24,
    gap_y = 435,
    minimum_width = 290,
    maximum_width = 290,
    background = false,
    update_interval = 10.0,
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
    color2 = 'F4A261',
    color3 = '94A3B8',
    use_xft = true,
    font = 'Ubuntu Mono:size=9.5',
};

conky.text = [[
${alignc}${color1}${font Ubuntu Mono:bold:size=11}☠  WANTED: DEAD OR ALIVE  ☠${font}${color}
${color3}${hr 1}${color}
${color3}Pirate:${color}   ${alignr}${color1}${font Ubuntu Mono:bold:size=10}__THEME_NAME__${font}${color}
${color3}Bounty:${color}   ${alignr}${color2}${font Ubuntu Mono:bold:size=10}฿ 3,000,000,000-${font}${color}
${color3}Haki:${color}     ${alignr}Conqueror's (${cpu cpu0}% load)
${color3}Stamina:${color}  ${alignr}Meat Needed (${memperc}% full)
${color3}${hr 1}${color}
${color2}${execi 60 shuf -n 1 -e "Status: Lost on the Thousand Sunny" "Status: Eating all the meat in the fridge" "Status: Challenging a Yonko right now" "Status: Sleeping mid-battle..." "Status: Zoro got lost in /dev/null" "Status: Nami raised the RAM tax 200%"}${color}
]];
