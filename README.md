# termrec.fish

> The termrec shell hook for fish.

[termrec](https://github.com/termrec/termrec) records a terminal session and
reconstructs a readable, command-aware transcript. To split the session into
per-command sections, it needs a small hook in your shell that marks each
command boundary. This is that hook, for fish.

The hook is inert outside a recording: it only emits markers when
`TERMREC_ACTIVE` is set.

## Installation

**With [fisher](https://github.com/jorgebucaran/fisher):**

```fish
fisher install termrec/termrec.fish
```

**Manually** — copy the plugin into your fish config directory:

```sh
git clone https://github.com/termrec/termrec.fish
cp -R termrec.fish/conf.d ~/.config/fish/
cp -R termrec.fish/functions ~/.config/fish/
```

Then restart fish. The hook exports `TERMREC_SUPPORT_ENABLED=1` so
`termrec run` knows it's installed — install
[termrec](https://github.com/termrec/termrec) itself to start recording.

## How it works

The hook emits OSC 777 markers into the session stream at command boundaries:

- `\033]777;termrec;command;<command>\007` — before a command runs
- `\033]777;termrec;prompt\007` — before a new prompt is drawn

The `fish_preexec` event passes the command line as `$argv[1]`; `fish_prompt`
marks the end of each command cycle. See [CONTRIBUTING.md](CONTRIBUTING.md)
for the details.

## License

MIT. See [LICENSE](LICENSE).
