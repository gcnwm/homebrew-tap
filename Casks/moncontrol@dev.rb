cask "moncontrol@dev" do
  version "0.1.1-dev.212"
  sha256 "a316561df0b5927c6d5ee67bcb8140b19dbf343e2fa995d9dfc56b406d9559e2"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  conflicts_with cask: "moncontrol"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
