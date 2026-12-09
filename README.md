# filnik/tap

Homebrew formulae and casks for:

- [Fan Monitor](https://github.com/filnik/mac-fans), a menu bar fan control for Apple Silicon Macs (cask).
- [iterm-claude-sidebar](https://github.com/filnik/iterm-claude-sidebar), an iTerm2 Toolbelt panel that lists
  the Claude Code sessions of the front window (formula).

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
brew install filnik/tap/iterm-claude-sidebar
mkdir -p "$HOME/Library/Application Support/iTerm2/Scripts/AutoLaunch"
ln -s "$(brew --prefix)/opt/iterm-claude-sidebar/libexec/claude_panel.py" "$HOME/Library/Application Support/iTerm2/Scripts/AutoLaunch/claude_panel.py"
```

Then start it once from **Scripts > AutoLaunch > claude_panel.py** in iTerm2. After `brew upgrade`, restart the
script (**Scripts > Manage > Console**, select `claude_panel.py`, **Restart**). Details in its
[README](https://github.com/filnik/iterm-claude-sidebar#install).

## CI

GitHub Actions runs `brew style` on the tap, and `brew audit --strict --online` and `brew livecheck` on the cask
and the formula, for every push and pull request. It installs neither.
