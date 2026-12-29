cask "meet-recorder" do
  version "0.1.2"
  sha256 "518688fd59326035ed0faa318f7fe1dcbfae3a042667e1bdc2cf57fd6868235c"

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
