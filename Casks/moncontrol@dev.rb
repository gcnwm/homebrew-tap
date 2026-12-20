cask "moncontrol@dev" do
  version "0.1.0-dev.106"
  sha256 "f01ce3e8f2759ba1ff383d36c41729270ef68524e73d963c06d430a93f182565"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
