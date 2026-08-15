# True when running inside a termrec recording. TERMREC_ACTIVE is exported
# by the `script` process that termrec spawns, so the hook stays inert in a
# normal shell.
function termrec_active
    set -q TERMREC_ACTIVE
end
