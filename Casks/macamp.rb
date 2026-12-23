cask "macamp" do
  version "0.21"
  sha256 "d365a6dd3ae7755563f549a19c9691b4276084a48e6fc8119c89cf31b1d7c0c8"

  url "https://github.com/alexrel/macamp/releases/download/v#{version}/MacAmp.dmg"
  name "MacAmp"
  desc "Winamp 2.95 reproduction with classic skins"
  homepage "https://github.com/alexrel/macamp"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "MacAmp.app"

  zap trash: [
    "~/Library/Application Support/MacAmp",
    "~/Library/Caches/alexrel.MacAmp",
    "~/Library/Caches/MacAmp",
    "~/Library/HTTPStorages/alexrel.MacAmp",
    "~/Library/HTTPStorages/alexrel.MacAmp.binarycookies",
    "~/Library/Preferences/alexrel.MacAmp.plist",
    "~/Library/Saved Application State/alexrel.MacAmp.savedState",
    "~/Library/WebKit/alexrel.MacAmp",
  ]

  caveats <<~EOS
    MacAmp is not signed with an Apple Developer ID, so macOS can't verify it on first launch.
    Launch it once, then open System Settings > Privacy & Security and click Open Anyway.

    MacAmp updates itself (Preferences > Setup > Check now); `brew upgrade` is not needed.
  EOS
end
