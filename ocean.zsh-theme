# Ocean gradient: deep blue -> ... -> sea green, white brackets throughout
ocean_white=$'%{\e[38;5;15m%}'   # square brackets
ocean_blue=$'%{\e[38;5;25m%}'    # %n  username      — deep ocean
ocean_abys=$'%{\e[38;5;27m%}'    # @                 — a touch shallower
ocean_mid=$'%{\e[38;5;33m%}'     # %m  hostname      — mid blue
ocean_azur=$'%{\e[38;5;39m%}'    # [date]            — azure
ocean_teal=$'%{\e[38;5;44m%}'    # [time]            — teal
ocean_cyan=$'%{\e[38;5;45m%}'    # %d  working dir   — reef line
ocean_green=$'%{\e[38;5;50m%}'   # venv + prompt     — surf zone
ocean_red=$'%{\e[1;31m%}'        # bold red          — prompt on failed command
ocean_reset=$'%{\e[0m%}'

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg_bold[blue]%}::git:(%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[blue]%}) %{$fg[yellow]%}%1{✗%}"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[blue]%})"

ZSH_THEME_VIRTUALENV_PREFIX="${ocean_green}::"
ZSH_THEME_VIRTUALENV_SUFFIX="${ocean_reset}"

PROMPT="${ocean_white}[${ocean_blue}%n${ocean_abys}@${ocean_mid}%m${ocean_white}]${ocean_white}[${ocean_azur}%D{%Y-%m-%d}${ocean_white}]${ocean_white}[${ocean_teal}%*${ocean_white}]
${ocean_white}(${ocean_cyan}%d\$(virtualenv_prompt_info)${ocean_white})
%(?:${ocean_green}%# :${ocean_red}%# )${ocean_reset}"

RPROMPT="\$(git_prompt_info)"
