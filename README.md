# homebrew-tap

Homebrew casks for [@pmbrull](https://github.com/pmbrull)'s tools.

```bash
brew install --cask pmbrull/tap/onair
brew install --cask pmbrull/tap/pomo
```

Homebrew expands `pmbrull/tap` to this repository.

| Cask | What it is |
|---|---|
| [`onair`](https://github.com/pmbrull/OnAir) | A macOS menu-bar app that sets your Slack status when your camera turns on, and puts the old one back when it turns off. |
| [`pomo`](https://github.com/pmbrull/pomo) | A macOS menu-bar study timer that keeps every app you did not choose out of the way until the round is over. |

Casks here are rendered by `scripts/make-cask.sh` in each source repo
([OnAir's](https://github.com/pmbrull/OnAir/blob/main/scripts/make-cask.sh),
[pomo's](https://github.com/pmbrull/pomo/blob/main/scripts/make-cask.sh)), which hashes what GitHub
serves rather than a local build — so the `sha256` cannot drift from what users actually download.

`onair` is a finished app. `pomo` is its source, and is built on your Mac while it installs, which takes
about a minute.
