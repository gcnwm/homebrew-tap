#!/usr/bin/env bash
# Writes both casks from MonControl's public releases.
set -euo pipefail
cd "$(dirname "$0")/.."
releases=https://github.com/gcnwm/moncontrol/releases/download

# Sets tag, version, build and digest from a release's only macOS arm64 DMG.
read_release() {
  local endpoint=$1 prerelease=$2 pattern=$3 release asset name url
  release=$(gh api "repos/gcnwm/moncontrol/releases/$endpoint")
  asset=$(jq -ce --argjson prerelease "$prerelease" --arg pattern "^MonControl-$pattern-[0-9]+-macos-arm64\\.dmg$" '
    select(.prerelease == $prerelease and (.draft | not))
    | [.assets[] | select(.state == "uploaded") | select(.name | test($pattern))]
    | if length != 1 then error("Expected exactly one macOS arm64 DMG") else .[0] end' <<< "$release")
  tag=$(jq -er '.tag_name' <<< "$release")
  name=$(jq -er '.name' <<< "$asset")
  digest=$(jq -er '.digest | select(test("^sha256:[a-f0-9]{64}$")) | ltrimstr("sha256:")' <<< "$asset")
  url=$(jq -er '.browser_download_url' <<< "$asset")
  [[ "$url" == "$releases/$tag/$name" ]]
  version=${name#MonControl-}
  version=${version%-macos-arm64.dmg}
  build=${version##*-}
  version=${version%-*}
}

mkdir -p Casks

read_release latest false '[0-9]+\.[0-9]+\.[0-9]+'
[[ "$tag" == "v$version" ]]
cat > Casks/moncontrol.rb <<EOF
cask "moncontrol" do
  version "$version,$build"
  sha256 "$digest"

  url "$releases/v#{version.csv.first}/MonControl-#{version.csv.first}-#{version.csv.second}-macos-arm64.dmg"
  name "MonControl"
  desc "MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  auto_updates true
  conflicts_with cask: "moncontrol@dev"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
EOF

read_release tags/dev true '[0-9]+\.[0-9]+\.[0-9]+-dev\.[0-9]+'
[[ "$tag" == dev && "${version##*.}" == "$build" ]]
cat > Casks/moncontrol@dev.rb <<EOF
cask "moncontrol@dev" do
  version "$version"
  sha256 "$digest"

  url "$releases/dev/MonControl-#{version}-#{version.to_s.split(".").last}-macos-arm64.dmg"
  name "MonControl Dev"
  desc "Development build of the MSI monitor control app"
  homepage "https://github.com/gcnwm/moncontrol"

  conflicts_with cask: "moncontrol"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonControl.app"
end
EOF
