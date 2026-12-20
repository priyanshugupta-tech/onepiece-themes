# One Piece Bash Prompt & Fastfetch-style Terminal Banner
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
    local banner_file="$_ONEPIECE_REPO_ROOT/shell/banners/${theme_id}.ans"

    local os_name kernel shell_ver de_name cpu_name ram_info disk_info uptime_str host_str
    os_name=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
    kernel=$(uname -r)
    shell_ver="bash ${BASH_VERSINFO[0]}.${BASH_VERSINFO[1]}"
    de_name="${XDG_CURRENT_DESKTOP:-GNOME} (${XDG_SESSION_TYPE:-wayland})"
    cpu_name=$(grep -m1 'model name' /proc/cpuinfo 2>/dev/null | cut -d: -f2 | xargs)
    ram_info=$(free -m 2>/dev/null | awk '/Mem:/ {printf "%.2f GiB / %.2f GiB (%.0f%%)", $3/1024, $2/1024, $3/$2*100}')
    disk_info=$(df -BG / 2>/dev/null | awk 'NR==2 {print $3 " / " $2 " (" $5 ")"}')
    uptime_str=$(uptime -p 2>/dev/null | sed 's/^up //')
    host_str="${USER}@$(hostname -s)"

    local -a art_lines=()
    if [[ -f "$banner_file" ]]; then
        mapfile -t art_lines < "$banner_file"
    else
        art_lines=(
            "          .-\"\"\"\"\"\"-.          "
            "        .'          '.        "
            "       /   O      O   \\       "
            "      :    ________    :      "
            "      |   /        \\   |      "
            "   .--+--+----------+--+--.   "
            "  '------------------------'  "
        )
    fi

    # Append bold YO! LUFFY block lettering centered under the left-side banner (52 cols)
    if [[ "$theme_id" == "luffy" ]]; then
        art_lines+=(
            "$(printf '%52s' '')"
            "     \e[38;2;253;224;71m██╗   ██╗ ██████╗ ██╗\e[0m  \e[38;2;248;113;113m _   _   _ ___ ___ _   _\e[0m "
            "     \e[38;2;251;191;36m╚██╗ ██╔╝██╔═══██╗██║\e[0m  \e[38;2;251;146;60m| | | | | | __| __| | | |\e[0m"
            "     \e[38;2;251;191;36m ╚████╔╝ ██║   ██║██║\e[0m  \e[38;2;251;191;36m| |_| |_| | _|| _| \\ V /\e[0m "
            "     \e[38;2;245;158;11m  ╚██╔╝  ██║   ██║╚═╝\e[0m  \e[38;2;253;224;71m|___|\\___/|_| |_|   |_|\e[0m  "
            "     \e[38;2;245;158;11m   ██║   ╚██████╔╝██╗\e[0m                           "
            "     \e[38;2;245;158;11m   ╚═╝    ╚═════╝ ╚═╝\e[0m                           "
        )
    fi

    local -a right_lines=(
        ""
        ""
        "\e[1;38;2;74;222;128m${host_str}\e[0m"
        "\e[38;5;240m──────────────────────────────────────────\e[0m"
        "\e[1;38;2;253;224;71mOS\e[0m       \e[38;2;226;232;240m${os_name:-Ubuntu}\e[0m"
        "\e[1;38;2;253;224;71mKernel\e[0m   \e[38;2;226;232;240m${kernel}\e[0m"
        "\e[1;38;2;253;224;71mShell\e[0m    \e[38;2;226;232;240m${shell_ver}\e[0m"
        "\e[1;38;2;253;224;71mDE\e[0m       \e[38;2;226;232;240m${de_name}\e[0m"
        "\e[1;${ansi}mTheme\e[0m    \e[38;2;245;243;255m${theme_name}\e[0m"
        "\e[1;${ansi}mQuote\e[0m    \e[38;2;192;132;252m\"${theme_quote}\"\e[0m"
        ""
        "\e[1;38;2;56;189;248mCPU\e[0m      \e[38;2;226;232;240m${cpu_name:-Unknown}\e[0m"
        "\e[1;38;2;56;189;248mRAM\e[0m      \e[38;2;226;232;240m${ram_info:-N/A}\e[0m"
        "\e[1;38;2;56;189;248mDisk\e[0m     \e[38;2;226;232;240m${disk_info:-N/A}\e[0m"
        ""
        "\e[1;38;2;248;113;113mUptime\e[0m   \e[38;2;226;232;240m${uptime_str:-N/A}\e[0m"
        ""
        "\e[38;5;196m● \e[38;5;208m● \e[38;5;221m● \e[38;5;46m● \e[38;5;51m● \e[38;5;39m● \e[38;5;177m● \e[38;5;255m●\e[0m"
    )

    local total=${#art_lines[@]}
    if ((${#right_lines[@]} > total)); then
        total=${#right_lines[@]}
    fi

    local cols=${COLUMNS:-$(tput cols 2>/dev/null || echo 100)}
    local pad_art
    pad_art=$(printf '%52s' '')

    printf "\n"
    local i
    for ((i = 0; i < total; i++)); do
        if ((i < ${#art_lines[@]})); then
            printf "  %b" "${art_lines[$i]}"
        else
            printf "  %s" "$pad_art"
        fi
        if ((cols >= 88)) && ((i < ${#right_lines[@]})) && [[ -n "${right_lines[$i]}" ]]; then
            printf "   %b" "${right_lines[$i]}"
        fi
        printf "\n"
    done

    if ((cols < 88)); then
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
