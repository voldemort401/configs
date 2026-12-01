if status is-interactive
export WINEPREFIX="$HOME/Documents/Games/wine_prefixes/default"
alias lsub="eza -Tl --icons "
alias ls="eza -l --icons "
set fish_greeting
fastfetch
starship init fish | source #Commands to run in interactive sessions can go here
end

# terminal-wakatime setup
set -gx PATH "$HOME/.wakatime" $PATH
terminal-wakatime init fish | source
export GPG_TTY=$(tty)
