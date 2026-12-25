cask "dockdart" do
  version "1.2.4"
  sha256 "d1cabd317eb09539fd2416345429fe894d018659e621a800298384a0c268741d"

  url "https://www.dockdart.com/download/DockDart-#{version}.dmg"
  name "DockDart"
  desc "Dock sidebar with browser tab switcher, live previews, and system utilities"
  homepage "https://www.dockdart.com/"

  livecheck do
    url "https://www.dockdart.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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
