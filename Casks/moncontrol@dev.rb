cask "moncontrol@dev" do
  version "0.2.0-dev.232"
  sha256 "5ab03bc0c265599e934a40f3602ce2f4cdc6465cded4c7341217dbf2f43a237b"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  conflicts_with cask: "moncontrol"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
