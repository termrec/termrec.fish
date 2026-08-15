# Contributing to termrec.fish

## How the hook works

This project is the termrec shell hook for fish, laid out as a standard fish
plugin:

- `conf.d/termrec.fish` — the hook logic, autoloaded by fish on startup.
- `functions/termrec_active.fish` — the shared `termrec_active` guard, loaded
  on first use.

termrec needs markers in the recording stream to split a session into
per-command sections; this hook emits them through fish events.

The hook defines three pieces:

- `termrec_active` — true when `$TERMREC_ACTIVE` is set (i.e. inside a termrec
  recording). The other functions no-op when it's false.
- `_termrec_preexec` — registered on the `fish_preexec` event, which passes
  the command line as `$argv[1]`. Emits the `command` marker with that text.
- `_termrec_precmd` — registered on the `fish_prompt` event. Emits the
  `prompt` marker, marking the end of the previous command cycle.

The hook also exports `TERMREC_SUPPORT_ENABLED=1` so `termrec run` refuses to
start when no hook is installed.

Marker format:

- `\033]777;termrec;command;<command>\007`
- `\033]777;termrec;prompt\007`

## Testing

There is no automated test harness for a shell hook; test it by hand:

1. Install the hook and the [termrec](https://github.com/termrec/termrec) CLI.
2. Start a recording with `termrec run demo`.
3. Run a few commands and `exit`.
4. Render with `termrec render demo` and check the transcript is split into
   one section per command.

## Conventions

- Keep the hook inert when `$TERMREC_ACTIVE` is not set.
- Keep the shared function names (`termrec_active`, `_termrec_precmd`,
  `_termrec_preexec`) and the marker format in sync with the bash and zsh
  hooks ([termrec.sh](https://github.com/termrec/termrec.sh),
  [termrec.zsh](https://github.com/termrec/termrec.zsh)).
