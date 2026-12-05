# hasan-munsi/tap

Homebrew formulae and casks by [hasan-munsi](https://github.com/hasan-munsi).

| Name | Kind | What it is |
|---|---|---|
| [kload](https://github.com/hasan-munsi/kload) | formula | Pick a Kubernetes cluster from all your kubeconfig files with the arrow keys |
| [mechanical-keyboard-for-mac](https://github.com/hasan-munsi/mechanical-keyboard-for-mac) | cask | Mechanical keyboard sounds for macOS, fully offline |

## Install

```bash
brew install hasan-munsi/tap/kload
brew install --cask --no-quarantine hasan-munsi/tap/mechanical-keyboard-for-mac
```

Or add the tap once, after which plain names work:

```bash
brew tap hasan-munsi/tap
brew install kload
brew install --cask --no-quarantine mechanical-keyboard-for-mac
```

Each formula's caveats (`brew info <name>`) say if anything else is needed; kload needs one `source` line in `~/.zshrc`.

`mechanical-keyboard-for-mac` needs `--no-quarantine` because it is ad-hoc signed and not
notarized — Gatekeeper would otherwise refuse to open it. It also needs Accessibility access,
granted in System Settings after first launch.
