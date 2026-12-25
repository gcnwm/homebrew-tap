# Homebrew tap for MonControl

Requires Apple Silicon and macOS 14 or later.

```sh
brew tap gcnwm/tap
brew install --cask gcnwm/tap/moncontrol       # stable
brew install --cask gcnwm/tap/moncontrol@dev   # or the current development build
```

If Homebrew refuses the untrusted cask, review it in `Casks/` and run `brew trust --cask gcnwm/tap/moncontrol` (or `moncontrol@dev`), then retry. This trusts only the named cask.

Both casks install `MonControl.app`, the same name the manual installer uses, so only one can be installed at a time. To switch channels, uninstall the other cask first. If you installed MonControl manually, quit it and move that app out of Applications before installing a cask. Do not delete the app's settings.

The builds are ad-hoc signed, not Apple-notarized. macOS blocks the first launch: allow it in **System Settings → Privacy & Security**. The casks do not change Gatekeeper settings.

## Updates

The stable app updates itself, so `brew upgrade` normally skips it. To update it, or the development build, through Homebrew:

```sh
brew update
brew upgrade --cask --greedy gcnwm/tap/moncontrol
brew upgrade --cask gcnwm/tap/moncontrol@dev
```

MonControl's release CI dispatches `sync-moncontrol` after a stable release and `sync-moncontrol-dev` after a dev release. This needs the `HOMEBREW_TAP_DISPATCH_TOKEN` secret in the MonControl repository: a fine-grained GitHub token with Contents: write on this tap only. The tap reads the public release metadata directly, not the event payload.

There is no scheduled polling. The rolling dev release removes old downloads, so an install may briefly return 404 after a new build is posted. Run **Sync MonControl casks** manually from Actions to refresh immediately, then run `brew update` again.
