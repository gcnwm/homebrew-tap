# Homebrew tap for MonControl

Install the current development build (Apple Silicon only):

```sh
brew install --cask gcnwm/tap/moncontrol@dev
```

If Homebrew prompts you to trust the third-party cask, review it first and follow Homebrew's prompt.

```sh
brew update
brew upgrade --cask gcnwm/tap/moncontrol@dev
```

This installs `MonControl.app`, the same app name used by the manual installer. It is not a side-by-side install. If you already installed MonControl manually, quit it and move that app bundle out of Applications before installing the cask; do not delete the app's settings.

This is the upstream [dev prerelease](https://github.com/gcnwm/moncontrol/releases/tag/dev), not the stable channel. The development DMG is ad-hoc signed, not Apple-notarized. The cask does not change Gatekeeper settings.

GitHub Actions checks for dev releases hourly and updates the pinned version and SHA-256. The upstream rolling dev release removes old downloads, so an install may briefly return 404 after a new build is posted. Run **Sync MonControl Dev cask** manually from Actions to refresh immediately, then run `brew update` again.
