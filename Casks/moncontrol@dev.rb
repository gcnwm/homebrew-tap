cask "moncontrol@dev" do
  version "0.2.1-dev.235"
  sha256 "cdf9293125a315a2a126059012e819df2c3d20da6521c45477f611bb98fa728d"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  conflicts_with cask: "moncontrol"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
