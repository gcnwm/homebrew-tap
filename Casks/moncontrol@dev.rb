cask "moncontrol@dev" do
  version "0.1.0-dev.150"
  sha256 "f12fd97d8613817ced0d71537d1ec5d7529918b7ec45d74d96a1ceffce80595e"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
