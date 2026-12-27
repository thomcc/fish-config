# If we've set an SSH_AUTH_SOCK universal var, but it's being clobbered by
# apple's default, erase it. most useful since i do something like
# `set -Ux SSH_AUTH_SOCK "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"`

if set -qU SSH_AUTH_SOCK && string match -q '*/com.apple.launchd.*/Listeners' "$SSH_AUTH_SOCK"
    set -eg SSH_AUTH_SOCK
end

