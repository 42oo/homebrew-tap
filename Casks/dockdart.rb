cask "dockdart" do
  version "1.2.5"
  sha256 "30e56f56290077cd200fd5ac288b1693b04c5124302f58a7b1a4a7a7d5292fdf"

  url "https://www.dockdart.com/download/DockDart-#{version}.dmg"
  name "DockDart"
  desc "Dock sidebar with browser tab switcher, live previews, and system utilities"
  homepage "https://www.dockdart.com/"

  livecheck do
    url "https://www.dockdart.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DockDart.app"

  uninstall quit: "com.dockdart.DockDart"

  zap trash: [
    "~/Library/Application Support/DockDart",
    "~/Library/Caches/com.dockdart.DockDart",
    "~/Library/Caches/DockDart",
    "~/Library/HTTPStorages/com.dockdart.DockDart",
    "~/Library/Preferences/com.dockdart.DockDart.plist",
    "~/Library/Saved Application State/com.dockdart.DockDart.savedState",
  ]
end
