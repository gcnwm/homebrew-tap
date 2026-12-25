cask "moncontrol" do
  version "0.1.0,202"
  sha256 "b07cfbc2fd17436a235bf407b62f6dd9cb9eec0b8f2bc6d58b7224ca87405252"

  url "https://github.com/gcnwm/moncontrol/releases/download/v#{version.csv.first}/MonControl-#{version.csv.first}-#{version.csv.second}-macos-arm64.dmg"
  name "MonControl"
  desc "MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  auto_updates true
  conflicts_with cask: "moncontrol@dev"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
