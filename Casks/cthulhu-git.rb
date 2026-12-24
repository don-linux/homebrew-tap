cask "cthulhu-git" do
  version "0.0.10"
  sha256 "2e7f7437ab969fae9c339a0cf8a3f59bfec2303ec46acbb10c9d74b542d98a75"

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
