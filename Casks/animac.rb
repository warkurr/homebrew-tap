cask "animac" do
  version "0.5.0"
  sha256 "f7b87e0c372301d81b2aa64885e3d82ef7fec50a9d35c0cc855f7525b97257bc"

  url "https://github.com/warkurr/AniMac/releases/download/v#{version}/AniMac.dmg"
  name "AniMac"
  desc "Native macOS client for AniList"
  homepage "https://github.com/warkurr/AniMac"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "AniMac.app"

  zap trash: [
    "~/Library/Application Support/AniMac",
    "~/Library/Caches/com.warkurr.animac",
    "~/Library/Preferences/com.warkurr.animac.plist",
  ]
end
