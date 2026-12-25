cask "fan-monitor" do
  version "0.1.9"
  sha256 "8f4b8e15a0b36bc55ca2d1ed2c51511ab865ba86754441f4a5eed66c1d2bc4ca"

  url "https://github.com/filnik/mac-fans/releases/download/v#{version}/Fan-Monitor-#{version}.dmg"
  name "Fan Monitor"
  desc "Menu bar fan control that starts the fans earlier, also in Power Nap"
  homepage "https://github.com/filnik/mac-fans"

  livecheck do
    url "https://updates.neednerd.dev/fan-monitor/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Fan Monitor.app"

  # Stopping fancurve hands the fans back to macOS first.
  uninstall launchctl: "dev.neednerd.fancurve",
            quit:      "dev.neednerd.fanmonitor"

  zap delete: [
        "/Library/Application Support/fancurve",
        "/var/db/fancurve",
        "/var/log/fancurve.err*",
        "/var/log/fancurve.log*",
      ],
      trash:  [
        "~/Library/Application Support/FanMonitor",
        "~/Library/Caches/dev.neednerd.fanmonitor",
        "~/Library/HTTPStorages/dev.neednerd.fanmonitor",
        "~/Library/Logs/FanMonitor",
        "~/Library/Preferences/dev.neednerd.fanmonitor.plist",
      ]

  caveats <<~EOS
    Before uninstalling, press Remove in Fan Monitor › Settings › About: it hands the fans back to macOS
    and unregisters the fan service from Login Items & Extensions.
  EOS
end
