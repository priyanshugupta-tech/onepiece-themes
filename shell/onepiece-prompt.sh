# One Piece Bash Prompt & Kitty/Terminal Fetch Banner
# Source this file in ~/.bashrc:
#   source "/home/priyanshu/.gemini/antigravity/scratch/one-piece-desktop/shell/onepiece-prompt.sh"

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
    if [[ -f "$state_file" ]]; then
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
    local right_col=$((cols - 40))
    if ((right_col < 56)); then
        right_col=56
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
        printf "\n"
        printf '\n%.0s' $(seq 1 "$total_rows")
        printf "\e[%dA" "$total_rows"

        local pos="" row=""
        printf '\e[6n' >/dev/tty
        IFS=';' read -r -t 0.3 -sdR pos _ </dev/tty || true
        row="${pos#*[}"
        if [[ "$row" =~ ^[0-9]+$ ]]; then
            local top=$((row - 1))
            kitty +kitten icat --transfer-mode=stream --place "46x18@2x${top}" --align left "$png_file" >/dev/tty 2>/dev/null || true
        fi

        local i
        for ((i = 0; i < total_rows; i++)); do
            if [[ "$theme_id" == "luffy" ]]; then
                if ((i == 19)); then
                    printf "         \e[1;38;2;253;224;71m▀▄▀ █▀█ █\e[0m   \e[1;38;2;248;113;113m█   █ █ █▀ █▀ ▀▄▀\e[0m"
                elif ((i == 20)); then
                    printf "          \e[1;38;2;251;191;36m█  █▄█ ▄\e[0m   \e[1;38;2;251;191;36m█▄▄ █▄█ █▀ █▀  █\e[0m"
                fi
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

_onepiece_update_prompt() {
    _onepiece_load_state
    local symbol="${ONEPIECE_THEME_SYMBOL:-☀}"
    local ansi="${ONEPIECE_THEME_ANSI:-38;5;221}"
    local theme_id="${ONEPIECE_THEME_ID:-luffy}"
    local git_info
    git_info=$(_onepiece_git_branch)

    PS1="\[\e[${ansi}m\][${symbol} ${theme_id}]\[\e[0m\] \[\e[1;37m\]\u@\h\[\e[0m\]:\[\e[38;5;81m\]\w\[\e[38;5;214m\]${git_info}\[\e[0m\]\n\$ "
}

if [[ "$PROMPT_COMMAND" != *"_onepiece_update_prompt"* ]]; then
    PROMPT_COMMAND="_onepiece_update_prompt${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
fi

onepiece-fetch() {
    _onepiece_print_banner
}

# Print character terminal art + system fetch automatically when an interactive shell initializes
if [[ $- == *i* ]] && [[ -z "${_ONEPIECE_BANNER_SHOWN:-}" ]]; then
    export _ONEPIECE_BANNER_SHOWN=1
    _onepiece_print_banner || true
fi
