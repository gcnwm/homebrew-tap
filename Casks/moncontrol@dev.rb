cask "moncontrol@dev" do
  version "0.1.0-dev.185"
  sha256 "1cbbc1c145f2e1adc4ec8095ee4590cb4cc19a4db46cf70afb83ae45a37329ac"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
