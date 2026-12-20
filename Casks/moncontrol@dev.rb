cask "moncontrol@dev" do
  version "0.1.0-dev.113"
  sha256 "1572f20d3ae9faf270f54ddb388f6b8970bcbd4ecc0e697a9321986c213c9319"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
