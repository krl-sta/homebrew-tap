cask "december" do
  version "1.0,112"
  sha256 "1c972f4e2594a8f57dcdd0c75893749fc933093ceadb6c0b9aa1ac852d7a399b"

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
