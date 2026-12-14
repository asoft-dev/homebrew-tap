cask "devtoolbox" do
  version "1.0.5"
  sha256 "2b113bd8778b790f96659fc6610da6123692321db73a2e3e9251d9770e45d650"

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
