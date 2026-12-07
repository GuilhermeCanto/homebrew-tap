# Homebrew tap for Kota

[Kota](https://github.com/GuilhermeCanto/kota) shows the usage limits of your AI coding accounts
in the macOS menu bar and in a side dock at the edge of your screen.

```sh
brew install --cask guilhermecanto/tap/kota
```

This installs `Kota.app` in Applications and the `kota` command line tool. Kota isn't signed with an
Apple Developer ID yet, so the first time, right-click Kota in Applications and choose **Open**.

Update with `brew upgrade --cask kota`. Remove it with `brew uninstall --cask kota`, or
`brew uninstall --zap --cask kota` to also delete its settings.
