cask "dockdart" do
  version "1.5.0"
  sha256 "b4756804b484d754d076c20992301631c6136ae9b51faa0894a9da1990890ebf"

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
