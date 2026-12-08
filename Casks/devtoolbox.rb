cask "devtoolbox" do
  version "1.0.4"
  sha256 "7075a90f3a0a1e8576e3e937bae52c02ee5413cf044163455abad38be62fa4db"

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
