cask "december" do
  version "1.0,113"
  sha256 "8c0aa4a5705c0888b89e8e0bfb8f10769c390ba1a123b7c6fe1232bba2f72587"

  url "https://github.com/krl-sta/December-updates/releases/download/#{version.csv.first}.#{version.csv.second}/December-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "December"
  desc "Dual-pane file manager"
  homepage "https://github.com/krl-sta/December-updates"

  livecheck do
    url "https://december-feed.k-stashevsky.workers.dev/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "December.app"

  zap trash: [
    "~/Library/Application Support/com.kirillstashevsky.december",
    "~/Library/Caches/com.kirillstashevsky.december",
    "~/Library/Preferences/com.kirillstashevsky.december.plist",
  ]
end
