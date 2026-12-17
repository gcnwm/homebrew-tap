cask "moncontrol@dev" do
  version "0.1.0-dev.101"
  sha256 "90b3af27fdf232356532500a4a2431ef2f3bebd1cded5230172f7962548cd958"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
