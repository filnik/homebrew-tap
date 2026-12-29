cask "meet-recorder" do
  version "0.1.4"
  sha256 "153968f65562ddcc2e16aee2064fd22d64c4f713862019f5564c06178e5043f3"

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
