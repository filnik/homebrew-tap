class ItermClaudeSidebar < Formula
  desc "Toolbelt panel for iTerm2 listing the Claude Code sessions of the front window"
  homepage "https://github.com/filnik/iterm-claude-sidebar"
  url "https://github.com/filnik/iterm-claude-sidebar/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "dec335865cbced6a4d66514685d4376ce3735c19bc8b7b6243d9e7f863f51c08"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # iTerm2 runs the panel with its own Python runtime; Python is only needed to test the install.
  depends_on "python@3.15" => :test

  def install
    libexec.install "claude_panel.py", "claude_sidebar.py"
    pkgshare.install "config.example.toml"
  end

  def caveats
    <<~EOS
      Link the launcher into iTerm2's AutoLaunch folder:
        mkdir -p "$HOME/Library/Application Support/iTerm2/Scripts/AutoLaunch"
        ln -s "$(brew --prefix)/opt/iterm-claude-sidebar/libexec/claude_panel.py" "$HOME/Library/Application Support/iTerm2/Scripts/AutoLaunch/claude_panel.py"

      Turn on Settings > General > Magic > Enable Python API, start the script once from
      Scripts > AutoLaunch > claude_panel.py, then tick Claude in View > Toolbelt.

      After `brew upgrade`, restart the script: Scripts > Manage > Console, select
      claude_panel.py, Restart. The panel keeps running the old version until then.

      Example config: #{opt_pkgshare}/config.example.toml
    EOS
  end

  test do
    (testpath/"stub/iterm2.py").write <<~PYTHON
      import claude_sidebar

      def run_forever(main):
          config = claude_sidebar.CONFIG
          print(main.__code__.co_filename, config["port"], config["language"], repr(config["error"]))
    PYTHON
    (testpath/"config.toml").write <<~TOML
      language = "it"
      port = 50123
    TOML
    (testpath/"AutoLaunch").mkpath
    ln_s opt_libexec/"claude_panel.py", testpath/"AutoLaunch/claude_panel.py"

    python = formula_opt_bin("python@3.15")/"python3.15"
    ENV["PYTHONPATH"] = testpath/"stub"
    ENV["CLAUDE_SIDEBAR_CONFIG"] = testpath/"config.toml"
    output = shell_output("#{python} #{testpath}/AutoLaunch/claude_panel.py")
    assert_match "/claude_sidebar.py 50123 it ''", output

    ENV["CLAUDE_SIDEBAR_CONFIG"] = pkgshare/"config.example.toml"
    assert_match " 47321 en ''", shell_output("#{python} #{testpath}/AutoLaunch/claude_panel.py")
  end
end
