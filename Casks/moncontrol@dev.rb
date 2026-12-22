cask "moncontrol@dev" do
  version "0.1.0-dev.148"
  sha256 "fa5f8dc6cc83cde571bf482e2491c72ad9aceccc69ef4b35d208ec05beb2cda2"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
