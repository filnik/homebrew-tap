cask "iterm-claude-sidebar" do
  version "0.3.2"
  sha256 "dd8379798a7008d8a6e45419b842e77f85d20e62421a597fbe310328396962f3"

  url "https://github.com/filnik/iterm-claude-sidebar/archive/refs/tags/v#{version}.tar.gz"
  name "iterm-claude-sidebar"
  desc "Toolbelt panel for iTerm2 listing the Claude Code sessions of the front window"
  homepage "https://github.com/filnik/iterm-claude-sidebar"

  livecheck do
    url :url
    strategy :github_latest
  end

  stage_only true

  # Links the launcher unless another file is there; Homebrew's sandbox blocks Apple Events, so the user starts it.
  postflight_steps do
    # iTerm2's own folder first: it may not exist yet, and the sandbox lets each step create one missing level
    mkdir_p "Library/Application Support/iTerm2", base: :home
    mkdir_p "Library/Application Support/iTerm2/Scripts/AutoLaunch", base: :home
    run "/bin/sh",
        args:           ["-c", <<~'SH', "sh", "{{staged_path}}/iterm-claude-sidebar-{{version}}/claude_panel.py"],
          link=~{{user}}/"Library/Application Support/iTerm2/Scripts/AutoLaunch/claude_panel.py"
          case "$(readlink "$link")" in
            */Caskroom/iterm-claude-sidebar/* | */opt/iterm-claude-sidebar/*) rm -f "$link" ;;
          esac
          if [ -e "$link" ] || [ -L "$link" ]; then
            echo "$link is not from this cask, so it was left as it is and the panel was not started."
            exit 0
          fi
          ln -s "$1" "$link" || exit 1
          if [ "$(defaults read com.googlecode.iterm2 EnableAPIServer 2>/dev/null)" != 1 ]; then
            echo "Turn on the Python API in iTerm2: Settings › General › Magic › Enable Python API."
            echo "Then start the panel from Scripts › AutoLaunch › claude_panel.py, or quit and reopen iTerm2."
            exit 0
          fi
          if ! pgrep -aqx iTerm2; then
            echo "iTerm2 starts the panel at its next launch. Find it in View › Toolbelt, not in Settings."
            exit 0
          fi
          panel='/Scripts/AutoLaunch/claude_panel\.py$'
          # In the panel's own update brew runs under the panel, which pgrep and pkill skip as an ancestor unless -a:
          # the update starts the version just linked by itself.
          if ! pgrep -qf "$panel" && pgrep -aqf "$panel"; then
            echo "The panel's update starts it again with this version."
            exit 0
          fi
          # A running panel starts the version just linked when it gets SIGUSR1; one older than 0.3.1 stops.
          if pkill -USR1 -f "$panel"; then
            echo "The panel starts again with this version. If the Claude panel stays empty, start it from"
            echo "Scripts › AutoLaunch › claude_panel.py: a panel older than 0.3.1 only stops."
            exit 0
          fi
          echo "Start the panel in iTerm2 from Scripts › AutoLaunch › claude_panel.py, or quit and reopen iTerm2."
          echo "Its first start opens the Toolbelt; later, find it in View › Toolbelt (⇧⌘B), not in Settings."
        SH
        print_stdout:   true,
        writable_paths: ["Library/Application Support/iTerm2/Scripts/AutoLaunch"],
        writable_base:  :home
  end

  # Stops the panel and removes the link, only when the link is this cask's.
  uninstall_preflight_steps do
    run "/bin/sh",
        args:           ["-c", <<~'SH'],
          link=~{{user}}/"Library/Application Support/iTerm2/Scripts/AutoLaunch/claude_panel.py"
          case "$(readlink "$link")" in
            */Caskroom/iterm-claude-sidebar/*)
              pkill -f '/Scripts/AutoLaunch/claude_panel\.py$'
              rm -f "$link"
              ;;
          esac
          exit 0
        SH
        writable_paths: ["Library/Application Support/iTerm2/Scripts/AutoLaunch"],
        writable_base:  :home
  end

  caveats <<~EOS
    In iTerm2, open View › Toolbelt › Show Toolbelt to see the Claude panel.
  EOS
end
