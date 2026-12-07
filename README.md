# filnik/tap

Homebrew casks for [Fan Monitor](https://github.com/filnik/mac-fans), a menu bar fan control for Apple Silicon Macs.

```sh
brew install --cask filnik/tap/fan-monitor
```

Fan Monitor updates itself; `brew upgrade` leaves it alone. To uninstall, press **Remove** in **Settings › About**
first, then:

```sh
brew uninstall --cask fan-monitor          # the app
brew uninstall --zap --cask fan-monitor    # the app, its settings, history and logs
```

GitHub Actions runs `brew style`, `brew audit --cask --strict --online` and `brew livecheck` on the cask for every
push and pull request. It never installs it.
