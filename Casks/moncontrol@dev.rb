cask "moncontrol@dev" do
  version "0.1.0-dev.96"
  sha256 "afe47e9c72453f3a88552766baebe73c4ed2705d524c2fd536ebad82b07786c6"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
