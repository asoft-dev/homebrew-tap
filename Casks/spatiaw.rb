cask "spatiaw" do
  version :latest
  sha256 :no_check

  url "https://spatiaw.online/mac/Spatiaw.dmg"
  name "Spatiaw"
  desc "Open and control your app windows on Apple Vision Pro and iPad"
  homepage "https://spatiaw.online/"

  depends_on macos: :sequoia

  app "SpatiawMac.app"

  uninstall quit: "online.spatiaw.SpatiawMac"

  zap trash: [
    "~/Library/Caches/online.spatiaw.SpatiawMac",
    "~/Library/HTTPStorages/online.spatiaw.SpatiawMac",
    "~/Library/Preferences/online.spatiaw.SpatiawMac.plist",
    "~/Library/Saved Application State/online.spatiaw.SpatiawMac.savedState",
  ]
end
