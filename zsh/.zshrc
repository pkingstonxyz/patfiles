PROMPT='%F{magenta}%n@%m %~ %# %f'

# Ansible test shell debug mode
alias atsd='PYTHONPATH="$PWD/lib:$PWD/test/lib:$PWD" python -m debugpy --connect 5678 "$(which ansible-test)" shell --dev-debug-on-demand'

# Make emacs client easier
alias ec=emacsclient

PATH=$HOME/.local/bin:$PATH

. "$HOME/.local/share/../bin/env"

[ -f "$HOME/.config/claude-code-vertex/env.sh" ] && . "$HOME/.config/claude-code-vertex/env.sh"
