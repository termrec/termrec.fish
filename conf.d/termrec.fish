# termrec hook for fish.
#
# Install as a fish plugin:
#   fisher install termrec/termrec.fish
#
# Emits OSC 777 markers so termrec can reconstruct a command-aware transcript:
#   \033]777;termrec;command;<command>\007  before a command runs
#   \033]777;termrec;prompt\007            before a new prompt is drawn

# Before each command line. fish_preexec passes the command line as $argv[1].
function _termrec_preexec --on-event fish_preexec
    if termrec_active
        printf "\033]777;termrec;command;%s\007" "$argv[1]"
    end
end

# Before each prompt is drawn — the end of the previous command cycle.
function _termrec_precmd --on-event fish_prompt
    if termrec_active
        printf "\033]777;termrec;prompt\007"
    end
end

# Marks that the termrec support hook is enabled in this shell.
set -gx TERMREC_SUPPORT_ENABLED 1
