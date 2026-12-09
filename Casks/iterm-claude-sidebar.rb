cask "iterm-claude-sidebar" do
  version "0.1.0"
  sha256 "dec335865cbced6a4d66514685d4376ce3735c19bc8b7b6243d9e7f863f51c08"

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
            echo "Then start the panel from Scripts › AutoLaunch › claude_panel.py."
            exit 0
          fi
          pgrep -aqx iTerm2 || exit 0
          pkill -f '/Scripts/AutoLaunch/claude_panel\.py$'
          echo "Start the panel in iTerm2 from Scripts › AutoLaunch › claude_panel.py."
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
