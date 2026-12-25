cask "moncontrol@dev" do
  version "0.1.0-dev.200"
  sha256 "a1f365a2bc5e3e9a41455b1399aa2bf31409a45f2ac346bd54e8fe19002c8e8d"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  conflicts_with cask: "moncontrol"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
