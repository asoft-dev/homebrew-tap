cask "devtoolbox" do
  version "1.0.1"
  sha256 "471f8495ebd0aaf260176d5e35a6a086e694d933783b1331781b95e7f08cc901"

  url "https://asoft.dev/toolbox/mac/DevToolbox-#{version}.dmg"
  name "DevToolbox"
  desc "SSH, storage, Git, database, search, network and API tools in one app"
  homepage "https://asoft.dev/toolbox/"

  livecheck do
    url "https://asoft.dev/toolbox/mac/"
    regex(/href=.*?DevToolbox[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :sequoia

  app "DevToolbox.app"

  uninstall quit: "dev.asoft.DevToolbox"

  zap trash: [
    "~/Library/Application Scripts/dev.asoft.DevToolbox",
    "~/Library/Containers/dev.asoft.DevToolbox",
  ]
end
