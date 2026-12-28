cask "cthulhu-git" do
  version "0.0.11"
  sha256 "6b70fc12a0056594adcfd740e306e98e78d3681f5e63b7473a03d3f7390b88d3"

  url "https://github.com/don-linux/Cthulhu-Git/releases/download/v#{version}/cthulhu-git-macos.dmg"
  name "Cthulhu Git"
  desc "Desktop Git client that shows a repository's branch, history and latest commit"
  homepage "https://github.com/don-linux/Cthulhu-Git"

  depends_on macos: :big_sur

  app "Cthulhu Git.app"

  caveats <<~EOS
    The app is not signed by Apple. The first time, open it from Finder, then
    go to System Settings → Privacy & Security and click Open Anyway.
    From a terminal:
      xattr -dr com.apple.quarantine "/Applications/Cthulhu Git.app"
  EOS
end
