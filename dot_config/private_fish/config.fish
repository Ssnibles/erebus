if status is-interactive
    # Commands to run in interactive sessions can go here
end

set --export PATH $HOME/.local/bin $PATH

set -gx EDITOR nvim
set -gx VISUAL nvim
