cask "meet-recorder" do
  version "0.1.3"
  sha256 "5ef6c21733d78d234257119fc2e100bd6b50fa7b79b53c9637bee5676424f0f6"

  url "https://github.com/filnik/meet-recorder/releases/download/v#{version}/Meet-Recorder-#{version}.dmg"
  name "Meet Recorder"
  desc "Record Google Meet calls from the menu bar"
  homepage "https://github.com/filnik/meet-recorder"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Meet Recorder.app"
end
