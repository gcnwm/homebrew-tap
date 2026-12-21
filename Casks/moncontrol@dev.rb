cask "moncontrol@dev" do
  version "0.1.0-dev.126"
  sha256 "4ec5b989d4e71f602a9e6d2afda1a1b6cc5a57ed5b0c6fc8dbd5619c0bb26036"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
