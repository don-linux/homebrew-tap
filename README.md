# don-linux Homebrew tap

Cask for [Cthulhu Git](https://github.com/don-linux/Cthulhu-Git).

```bash
brew install --cask don-linux/tap/cthulhu-git
```

The first open is blocked by Gatekeeper because the app is not signed by Apple. Follow the caveats: **Open Anyway** in System Settings, or

```bash
xattr -dr com.apple.quarantine "/Applications/Cthulhu Git.app"
```

`Casks/cthulhu-git.rb` currently has a placeholder `sha256`. The `channels` job in Cthulhu-Git's `release.yml` writes the real `version` and `sha256` when a `v*` tag is published. Upload this folder to `don-linux/homebrew-tap` before tagging `v0.0.10`.
