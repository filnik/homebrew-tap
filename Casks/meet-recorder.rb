cask "meet-recorder" do
  version "0.1.0"
  sha256 "09431a262cf13d41f4ea0ea8822439113c08891a146ad33bce3b71f9656b8c43"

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
