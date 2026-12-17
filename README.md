# Homebrew tap for MonControl

Install the current development build (Apple Silicon, macOS 14 or later). For the local checkout:

```sh
brew tap gcnwm/tap "$HOME/Dev/repos/homebrew-tap"
brew install --cask gcnwm/tap/moncontrol@dev
```

If Homebrew refuses the untrusted cask, review `Casks/moncontrol@dev.rb` and run `brew trust --cask gcnwm/tap/moncontrol@dev`, then retry. This trusts only the named cask.

```sh
brew update
brew upgrade --cask gcnwm/tap/moncontrol@dev
```

This installs `MonControl.app`, the same app name used by the manual installer. It is not a side-by-side install. If you already installed MonControl manually, quit it and move that app bundle out of Applications before installing the cask; do not delete the app's settings.

This is the upstream [dev prerelease](https://github.com/gcnwm/moncontrol/releases/tag/dev), not the stable channel. The development DMG is ad-hoc signed, not Apple-notarized. The cask does not change Gatekeeper settings.

Once this tap is published, MonControl CI can dispatch `sync-moncontrol-dev` after a successful dev release. Configure the `HOMEBREW_TAP_DISPATCH_TOKEN` secret in the MonControl repository with a fine-grained GitHub token that has Contents: write on this tap repository only. The tap reads the public release metadata directly, not the event payload.

GitHub Actions also checks for dev releases hourly and updates the pinned version and SHA-256. The upstream rolling dev release removes old downloads, so an install may briefly return 404 after a new build is posted. Run **Sync MonControl Dev cask** manually from Actions to refresh immediately, then run `brew update` again.
