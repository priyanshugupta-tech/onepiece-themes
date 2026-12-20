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
    local banner_file="$_ONEPIECE_REPO_ROOT/shell/banners/${theme_id}.ans"
    if [[ -f "$banner_file" ]]; then
        cat "$banner_file"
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
    _onepiece_load_state
    local ansi="${ONEPIECE_THEME_ANSI:-38;5;221}"
    local name="${ONEPIECE_THEME_NAME:-Luffy Theme}"
    local quote="${ONEPIECE_THEME_QUOTE:-This is my peak!!}"
    local os_name kernel shell_name
    os_name=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
    kernel=$(uname -r)
    shell_name=$(basename "$SHELL")

    if ! _onepiece_print_banner; then
        printf "\e[%sm" "$ansi"
        cat << 'EOF'
          .-""""""-.
        .'          '.
       /   O      O   \
      :    ________    :
      |   /        \   |
   .--+--+----------+--+--.
  '------------------------'
EOF
        printf "\e[0m"
    fi
    printf "\n"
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
