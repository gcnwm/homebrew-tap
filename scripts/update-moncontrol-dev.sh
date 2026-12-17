#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

asset=$(gh api repos/gcnwm/moncontrol/releases/tags/dev | jq -ce '
  select(.tag_name == "dev" and .prerelease and (.draft | not))
  | [.assets[]
     | select(.state == "uploaded")
     | select(.name | test("^MonControl-[0-9]+\\.[0-9]+\\.[0-9]+-dev\\.[0-9]+-[0-9]+-macos-arm64\\.dmg$"))]
  | if length != 1 then error("Expected exactly one dev macOS arm64 DMG") else .[0] end')
name=$(jq -er '.name' <<< "$asset")
digest=$(jq -er '.digest | select(test("^sha256:[a-f0-9]{64}$")) | ltrimstr("sha256:")' <<< "$asset")
url=$(jq -er '.browser_download_url' <<< "$asset")
[[ "$url" == "https://github.com/gcnwm/moncontrol/releases/download/dev/$name" ]]
version=${name#MonControl-}
version=${version%-macos-arm64.dmg}
build=${version##*-}
version=${version%-*}
[[ "${version##*.}" == "$build" ]]

mkdir -p Casks
cat > Casks/moncontrol@dev.rb <<EOF
cask "moncontrol@dev" do
  version "$version"
  sha256 "$digest"

  url "https://github.com/gcnwm/moncontrol/releases/download/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
EOF
