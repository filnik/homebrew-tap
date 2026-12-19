# filnik/tap

Homebrew casks for:

- [Fan Monitor](https://github.com/filnik/mac-fans), a menu bar fan control for Apple Silicon Macs.
- [iterm-claude-sidebar](https://github.com/filnik/iterm-claude-sidebar), an iTerm2 Toolbelt panel that lists
  the Claude Code sessions of the front window.
- [Meet Recorder](https://github.com/filnik/meet-recorder) records Google Meet calls from the menu bar and writes the notes.

## Fan Monitor

```sh
brew install --cask filnik/tap/fan-monitor
```

Fan Monitor updates itself; `brew upgrade` leaves it alone. To uninstall, press **Remove** in **Settings › About**
first, then:

```sh
brew uninstall --cask fan-monitor          # the app
brew uninstall --zap --cask fan-monitor    # the app, its settings, history and logs
```

## iterm-claude-sidebar

```sh
brew install --cask filnik/tap/iterm-claude-sidebar
```

The cask links the panel into iTerm2's AutoLaunch folder, so it starts with iTerm2. The first time, start it from
**Scripts › AutoLaunch › claude_panel.py**: it opens the Toolbelt with the panel. The panel can update itself, and
after a `brew upgrade` made by hand it starts again with the new version (from 0.3.1; an older panel only stops).
If a `claude_panel.py` that is not from the cask is already in AutoLaunch, the cask leaves it alone. Details in its
[README](https://github.com/filnik/iterm-claude-sidebar#install).

## Meet Recorder

```sh
brew install --cask filnik/tap/meet-recorder
```

Meet Recorder requires Apple Silicon and macOS 15 (Sequoia) or newer. It updates itself, so `brew upgrade` leaves it alone.
To uninstall:

```sh
brew uninstall --cask meet-recorder
```

## CI

GitHub Actions runs `brew style` on the tap, and `brew audit --strict --online` and `brew livecheck` on every cask,
for every push and pull request. It installs and uninstalls only iterm-claude-sidebar.
