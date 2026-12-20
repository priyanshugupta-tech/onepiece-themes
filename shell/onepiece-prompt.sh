# One Piece Bash Prompt & Fetch Banner
# Source this file in ~/.bashrc:
#   source "/home/priyanshu/.gemini/antigravity/scratch/one-piece-desktop/shell/onepiece-prompt.sh"

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

_onepiece_git_branch() {
    local branch
    branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
    if [[ -n "$branch" ]]; then
        printf " (%s)" "$branch"
    fi
}

_onepiece_update_prompt() {
    local state_file="$HOME/.config/onepiece-theme/current.sh"
    if [[ -f "$state_file" ]]; then
        # shellcheck disable=SC1090
        source "$state_file"
    fi
    local symbol="${ONEPIECE_THEME_SYMBOL:-☠}"
    local ansi="${ONEPIECE_THEME_ANSI:-38;5;221}"
    local theme_id="${ONEPIECE_THEME_ID:-strawhat}"
    local git_info
    git_info=$(_onepiece_git_branch)

    PS1="\[\e[${ansi}m\][${symbol} ${theme_id}]\[\e[0m\] \[\e[1;37m\]\u@\h\[\e[0m\]:\[\e[38;5;81m\]\w\[\e[38;5;214m\]${git_info}\[\e[0m\]\n\$ "
}

if [[ "$PROMPT_COMMAND" != *"_onepiece_update_prompt"* ]]; then
    PROMPT_COMMAND="_onepiece_update_prompt${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
fi

onepiece-fetch() {
    local state_file="$HOME/.config/onepiece-theme/current.sh"
    if [[ -f "$state_file" ]]; then
        # shellcheck disable=SC1090
        source "$state_file"
    fi
    local ansi="${ONEPIECE_THEME_ANSI:-38;5;221}"
    local name="${ONEPIECE_THEME_NAME:-Straw Hat Crew}"
    local quote="${ONEPIECE_THEME_QUOTE:-I am gonna be King of the Pirates!}"
    local os_name kernel shell_name
    os_name=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
    kernel=$(uname -r)
    shell_name=$(basename "$SHELL")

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
    printf "\e[0m\n"
    printf "  \e[1mTheme:\e[0m   %s\n" "$name"
    printf "  \e[1mQuote:\e[0m   \"%s\"\n" "$quote"
    printf "  \e[1mOS:\e[0m      %s\n" "${os_name:-Ubuntu}"
    printf "  \e[1mKernel:\e[0m  %s\n" "$kernel"
    printf "  \e[1mDE:\e[0m      %s (%s)\n" "${XDG_CURRENT_DESKTOP:-GNOME}" "${XDG_SESSION_TYPE:-wayland}"
    printf "  \e[1mShell:\e[0m   %s\n\n" "$shell_name"
}
