# One Piece Bash Prompt & Terminal Banner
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

    local os_name shell_name
    os_name=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
    shell_name=$(basename "$SHELL")

    local -a right_lines=()
    if [[ "$theme_id" == "luffy" ]]; then
        right_lines=(
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            "\e[38;2;253;224;71m██╗   ██╗ ██████╗ ██╗\e[0m"
            "\e[38;2;253;224;71m╚██╗ ██╔╝██╔═══██╗██║\e[0m"
            "\e[38;2;251;191;36m ╚████╔╝ ██║   ██║██║\e[0m"
            "\e[38;2;251;191;36m  ╚██╔╝  ██║   ██║╚═╝\e[0m"
            "\e[38;2;245;158;11m   ██║   ╚██████╔╝██╗\e[0m"
            "\e[38;2;245;158;11m   ╚═╝    ╚═════╝ ╚═╝\e[0m"
            ""
            "\e[38;2;248;113;113m██╗     ██╗   ██╗███████╗███████╗██╗   ██╗\e[0m"
            "\e[38;2;248;113;113m██║     ██║   ██║██╔════╝██╔════╝╚██╗ ██╔╝\e[0m"
            "\e[38;2;251;146;60m██║     ██║   ██║█████╗  █████╗   ╚████╔╝ \e[0m"
            "\e[38;2;251;191;36m██║     ██║   ██║██╔══╝  ██╔══╝    ╚██╔╝  \e[0m"
            "\e[38;2;253;224;71m███████╗╚██████╔╝██║     ██║        ██║   \e[0m"
            "\e[38;2;253;224;71m╚══════╝ ╚═════╝ ╚═╝     ╚═╝        ╚═╝   \e[0m"
            "\e[38;5;240m──────────────────────────────────────────\e[0m"
            "\e[1;38;2;253;224;71mTheme   :\e[0m \e[38;2;245;243;255m${theme_name}\e[0m"
            "\e[1;38;2;253;224;71mQuote   :\e[0m \e[38;2;192;132;252m\"${theme_quote}\"\e[0m"
            "\e[1;38;2;253;224;71mOS      :\e[0m \e[38;2;226;232;240m${os_name:-Ubuntu}\e[0m"
            "\e[1;38;2;253;224;71mShell   :\e[0m \e[38;2;226;232;240m${shell_name}\e[0m"
        )
    else
        right_lines=(
            ""
            ""
            "\e[1;${ansi}m${theme_name}\e[0m"
            "\e[38;5;240m────────────────────────────────────\e[0m"
            "\e[1;${ansi}mQuote   :\e[0m \"${theme_quote}\""
            "\e[1;${ansi}mOS      :\e[0m ${os_name:-Ubuntu}"
            "\e[1;${ansi}mShell   :\e[0m ${shell_name}"
        )
    fi

    if [[ -f "$banner_file" ]]; then
        local -a art_lines=()
        mapfile -t art_lines < "$banner_file"
        local total=${#art_lines[@]}
        local cols=${COLUMNS:-$(tput cols 2>/dev/null || echo 100)}

        printf "\n"
        local i
        for ((i = 0; i < total; i++)); do
            printf "  %s" "${art_lines[$i]}"
            if ((cols >= 132)) && ((i < ${#right_lines[@]})) && [[ -n "${right_lines[$i]}" ]]; then
                printf "    %b" "${right_lines[$i]}"
            fi
            printf "\n"
        done
        if ((cols < 132)); then
            printf "\n"
            for line in "${right_lines[@]}"; do
                [[ -n "$line" ]] && printf "  %b\n" "$line"
            done
        fi
        printf "\n"
        return 0
    fi
    return 1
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
    if _onepiece_print_banner; then
        return 0
    fi
    _onepiece_load_state
    local ansi="${ONEPIECE_THEME_ANSI:-38;5;221}"
    local name="${ONEPIECE_THEME_NAME:-Luffy Theme}"
    local quote="${ONEPIECE_THEME_QUOTE:-This is my peak!!}"
    local os_name kernel shell_name
    os_name=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
    kernel=$(uname -r)
    shell_name=$(basename "$SHELL")

    printf "\n\e[%sm" "$ansi"
    cat << 'EOF'
          .-""""""-.
        .'          '.
       /   O      O   \
      :    ________    :
      |   /        \   |
   .--+--+----------+--+--.
  '------------------------'
EOF
    printf "\e[0m\n"
    printf "  \e[1mTheme:\e[0m   %s\n" "$name"
    printf "  \e[1mQuote:\e[0m   \"%s\"\n" "$quote"
    printf "  \e[1mOS:\e[0m      %s\n" "${os_name:-Ubuntu}"
    printf "  \e[1mKernel:\e[0m  %s\n" "$kernel"
    printf "  \e[1mDE:\e[0m      %s (%s)\n" "${XDG_CURRENT_DESKTOP:-GNOME}" "${XDG_SESSION_TYPE:-wayland}"
    printf "  \e[1mShell:\e[0m   %s\n\n" "$shell_name"
}

# Print character terminal art automatically when an interactive shell initializes
if [[ $- == *i* ]] && [[ -z "${_ONEPIECE_BANNER_SHOWN:-}" ]]; then
    export _ONEPIECE_BANNER_SHOWN=1
    _onepiece_print_banner || true
fi
