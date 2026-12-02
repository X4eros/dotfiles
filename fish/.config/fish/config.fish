if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

source (/usr/bin/starship init fish --print-full-init | psub)

export EDITOR=helix
export TERMINAL="ghostty"

fzf_configure_bindings --directory=ctrl-f --variables=ctrl-alt-v
set fzf_fd_opts --hidden

alias start-stream="systemctl --user start punktfunk-host punktfunk-scripting.service punktfunk-web.service"
alias stop-stream="systemctl --user stop punktfunk-host punktfunk-scripting.service punktfunk-web.service"
