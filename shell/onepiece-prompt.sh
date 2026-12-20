# Only activate banner/fetch inside Kitty; leave regular Bash / GNOME Terminal untouched
if [[ -z "${KITTY_WINDOW_ID:-}" ]] && [[ "${TERM:-}" != "xterm-kitty" ]]; then
    return 0 2>/dev/null || exit 0
fi

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

_ONEPIECE_SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
_ONEPIECE_REPO_ROOT="$(cd "$_ONEPIECE_SCRIPT_DIR/.." && pwd)"

_onepiece_git_branch() {
    local branch
    branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
    if [[ -n "$branch" ]]; then
        printf " (%s)" "$branch"
    fi
}

_onepiece_load_state() {
    local state_file="$HOME/.config/onepiece-theme/current.sh"
    if [[ -z "${ONEPIECE_THEME_LOCKED:-}" ]] && [[ -f "$state_file" ]]; then
        # shellcheck disable=SC1090
        source "$state_file"
    fi
}

_onepiece_print_banner() {
    _onepiece_load_state
    local theme_id="${ONEPIECE_THEME_ID:-luffy}"
    local theme_name="${ONEPIECE_THEME_NAME:-Luffy Theme}"
    local theme_quote="${ONEPIECE_THEME_QUOTE:-This is my peak!!}"
    local ansi="${ONEPIECE_THEME_ANSI:-38;5;221}"
    local png_file="$_ONEPIECE_REPO_ROOT/shell/banners/${theme_id}.png"
    local ans_file="$_ONEPIECE_REPO_ROOT/shell/banners/${theme_id}.ans"

    local os_name kernel shell_ver term_name de_name cpu_name ram_info disk_info uptime_str host_str
    os_name=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
    kernel=$(uname -r)
    shell_ver="bash ${BASH_VERSINFO[0]}.${BASH_VERSINFO[1]}"
    term_name="${TERM_PROGRAM:-${TERM:-unknown}}"
    [[ -n "${KITTY_WINDOW_ID:-}" ]] && term_name="kitty"
    de_name="${XDG_CURRENT_DESKTOP:-GNOME} (${XDG_SESSION_TYPE:-wayland})"
    cpu_name=$(grep -m1 'model name' /proc/cpuinfo 2>/dev/null | cut -d: -f2 | sed -E 's/13th Gen //; s/\(R\)//g; s/\(TM\)//g' | xargs)
    ram_info=$(free -m 2>/dev/null | awk '/Mem:/ {printf "%.2f GiB / %.2f GiB (%.0f%%)", $3/1024, $2/1024, $3/$2*100}')
    disk_info=$(df -BG / 2>/dev/null | awk 'NR==2 {print $3 " / " $2 " (" $5 ")"}')
    uptime_str=$(uptime -p 2>/dev/null | sed 's/^up //')
    host_str="${USER}@$(hostname -s)"

    local cols
    cols=$(tput cols 2>/dev/null || echo "${COLUMNS:-118}")
    if [[ -n "${COLUMNS:-}" ]] && ((COLUMNS > 0)); then
        cols=$COLUMNS
    fi
    local right_col=54
    if ((cols >= 110)); then
        right_col=58
    fi

    local -a quote_lines=()
    mapfile -t quote_lines < <(printf '%s' "\"${theme_quote}\"" | fold -s -w 32)

    local -a right_lines=(
        ""
        "\e[1;38;2;74;222;128m${host_str}\e[0m"
        "\e[38;5;240m──────────────────────────────────────\e[0m"
        "\e[1;38;2;253;224;71mOS\e[0m        \e[38;2;226;232;240m${os_name:-Ubuntu}\e[0m"
        "\e[1;38;2;253;224;71mKernel\e[0m    \e[38;2;226;232;240m${kernel}\e[0m"
        "\e[1;38;2;253;224;71mShell\e[0m     \e[38;2;226;232;240m${shell_ver}\e[0m"
        "\e[1;38;2;253;224;71mTerminal\e[0m  \e[38;2;226;232;240m${term_name}\e[0m"
        "\e[1;38;2;253;224;71mDE\e[0m        \e[38;2;226;232;240m${de_name}\e[0m"
        "\e[1;${ansi}mTheme\e[0m     \e[38;2;245;243;255m${theme_name}\e[0m"
        "\e[1;${ansi}mQuote\e[0m     \e[38;2;192;132;252m${quote_lines[0]}\e[0m"
    )
    local q_idx
    for ((q_idx = 1; q_idx < ${#quote_lines[@]}; q_idx++)); do
        right_lines+=("          \e[38;2;192;132;252m${quote_lines[$q_idx]}\e[0m")
    done
    right_lines+=(
        ""
        "\e[1;38;2;56;189;248mCPU\e[0m       \e[38;2;226;232;240m${cpu_name:-Unknown}\e[0m"
        "\e[1;38;2;56;189;248mRAM\e[0m       \e[38;2;226;232;240m${ram_info:-N/A}\e[0m"
        "\e[1;38;2;56;189;248mDisk\e[0m      \e[38;2;226;232;240m${disk_info:-N/A}\e[0m"
        ""
        "\e[1;38;2;248;113;113mUptime\e[0m    \e[38;2;226;232;240m${uptime_str:-N/A}\e[0m"
        ""
        "\e[38;5;196m● \e[38;5;208m● \e[38;5;221m● \e[38;5;46m● \e[38;5;51m● \e[38;5;39m● \e[38;5;177m● \e[38;5;255m●\e[0m"
    )

    # Pixel-perfect 720p PNG mode when running inside Kitty
    if [[ -t 1 ]] && [[ -f "$png_file" ]] && { [[ -n "${KITTY_WINDOW_ID:-}" ]] || [[ "${TERM:-}" == "xterm-kitty" ]]; }; then
        local total_rows=22
        printf "\e[2J\e[H"
        kitty +kitten icat --clear >/dev/tty 2>/dev/null || true
        kitty +kitten icat --transfer-mode=stream --place "46x18@2x1" --align left "$png_file" >/dev/tty 2>/dev/null || true

        local t_line1="" t_line2=""
        case "$theme_id" in
            luffy)
                t_line1="         \e[1;38;2;253;224;71m▀▄▀ █▀█ █\e[0m   \e[1;38;2;230;57;70m█   █ █ █▀ █▀ ▀▄▀\e[0m"
                t_line2="          \e[1;38;2;244;162;97m█  █▄█ ▄\e[0m   \e[1;38;2;244;162;97m█▄▄ █▄█ █▀ █▀  █\e[0m"
                ;;
            zoro)
                t_line1="          \e[1;38;2;34;197;94m▀█ █▀█ █▀█ █▀█\e[0m   \e[1;38;2;168;85;247m⚔\e[0m"
                t_line2="          \e[1;38;2;74;222;128m█▄ █▄█ █▀▄ █▄█\e[0m"
                ;;
            nami)
                t_line1="          \e[1;38;2;249;115;22m█▄ █ ▄▀█ █▀▄▀█ █\e[0m   \e[1;38;2;250;204;21m⚡\e[0m"
                t_line2="          \e[1;38;2;251;146;60m█ ▀█ █▀█ █ ▀ █ █\e[0m"
                ;;
            garp)
                t_line1="          \e[1;38;2;217;70;239m█▀▀ ▄▀█ █▀█ █▀█\e[0m   \e[1;38;2;250;204;21m✦\e[0m"
                t_line2="          \e[1;38;2;129;140;248m█▄█ █▀█ █▀▄ █▀▀\e[0m"
                ;;
            roger)
                t_line1="         \e[1;38;2;245;158;11m█▀█ █▀█ █▀▀ █▀▀ █▀█\e[0m"
                t_line2="         \e[1;38;2;220;38;38m█▀▄ █▄█ █▄█ ██▄ █▀▄\e[0m"
                ;;
            gear4)
                t_line1="         \e[1;38;2;244;63;94m█▀▀ █▀▀ ▄▀█ █▀█\e[0m  \e[1;38;2;251;146;60m█ █\e[0m"
                t_line2="         \e[1;38;2;251;146;60m█▄█ ██▄ █▀█ █▀▄\e[0m  \e[1;38;2;244;63;94m▀▀█\e[0m"
                ;;
        esac

        local i
        for ((i = 0; i < total_rows; i++)); do
            if ((i == 19)) && [[ -n "$t_line1" ]]; then
                printf "%b" "$t_line1"
            elif ((i == 20)) && [[ -n "$t_line2" ]]; then
                printf "%b" "$t_line2"
            fi
            if ((cols >= 94)) && ((i < ${#right_lines[@]})) && [[ -n "${right_lines[$i]}" ]]; then
                printf "\e[%dG%b" "$right_col" "${right_lines[$i]}"
            fi
            printf "\n"
        done
        printf "\n"
        return 0
    fi

    # Fallback: 2x2 Quadrant TrueColor art for GNOME Terminal and other terminals
    local -a art_lines=()
    if [[ -f "$ans_file" ]]; then
        mapfile -t art_lines < "$ans_file"
    fi
    if [[ "$theme_id" == "luffy" ]]; then
        art_lines+=(
            "$(printf '%60s' '')"
            "               \e[1;38;2;253;224;71m▀▄▀ █▀█ █\e[0m   \e[1;38;2;248;113;113m█   █ █ █▀ █▀ ▀▄▀\e[0m"
            "                \e[1;38;2;251;191;36m█  █▄█ ▄\e[0m   \e[1;38;2;251;191;36m█▄▄ █▄█ █▀ █▀  █\e[0m"
        )
    fi

    local total=${#art_lines[@]}
    if ((${#right_lines[@]} > total)); then
        total=${#right_lines[@]}
    fi
    if ((right_col < 66)); then
        right_col=66
    fi

    printf "\n"
    local i
    for ((i = 0; i < total; i++)); do
        if ((i < ${#art_lines[@]})); then
            printf "  %b" "${art_lines[$i]}"
        fi
        if ((cols >= 104)) && ((i < ${#right_lines[@]})) && [[ -n "${right_lines[$i]}" ]]; then
            printf "\e[%dG%b" "$right_col" "${right_lines[$i]}"
        fi
        printf "\n"
    done

    if ((cols < 104)); then
        printf "\n"
        for line in "${right_lines[@]}"; do
            [[ -n "$line" ]] && printf "  %b\n" "$line"
        done
    fi
    printf "\n"
    return 0
}

_onepiece_set_title() {
    _onepiece_load_state
    local symbol="${ONEPIECE_THEME_SYMBOL:-☀}"
    local name="${ONEPIECE_THEME_NAME:-Luffy Theme}"
    local cwd="${PWD/#$HOME/\~}"
    printf '\e]0;%s %s — %s\a' "$symbol" "$name" "$cwd"
}

if [[ "${PROMPT_COMMAND:-}" != *"_onepiece_set_title"* ]]; then
    PROMPT_COMMAND="_onepiece_set_title${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
fi

onepiece-fetch() {
    _onepiece_print_banner
}

onepiece-shell() {
    local tid="${1:-}"
    if [[ -z "$tid" ]]; then
        echo "Usage: onepiece-shell <luffy|zoro|nami|garp|roger|gear4>"
        return 1
    fi
    local theme_conf="$_ONEPIECE_REPO_ROOT/shell/kitty-themes/${tid}.conf"
    if [[ ! -f "$theme_conf" ]]; then
        echo "Unknown theme: $tid"
        return 1
    fi
    nohup kitty -o "include $theme_conf" -e bash -ic "export ONEPIECE_THEME_LOCKED=1 ONEPIECE_THEME_ID=$tid; _onepiece_print_banner; exec bash" >/dev/null 2>&1 &
}

clear() {
    kitty +kitten icat --clear >/dev/tty 2>/dev/null || true
    command clear "$@"
}

# Print character terminal art + system fetch automatically when an interactive shell initializes
if [[ $- == *i* ]] && [[ -z "${_ONEPIECE_BANNER_SHOWN:-}" ]]; then
    export _ONEPIECE_BANNER_SHOWN=1
    _onepiece_print_banner || true
fi
