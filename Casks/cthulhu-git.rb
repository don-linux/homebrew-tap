cask "cthulhu-git" do
  version "0.0.12"
  sha256 "97a9bcb76e51bbd6fbb794fa4d1dbc5d0329ceb05a6c1b5e11eda3d54ffe31a6"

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
