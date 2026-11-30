if status is-interactive
    # Start Polkit authentication agent for SSH sessions
    if set -q SSH_TTY
        pkttyagent --process $fish_pid >/dev/null 2>&1 &
        disown
    end
end

# Initialise Starship
starship init fish | source
