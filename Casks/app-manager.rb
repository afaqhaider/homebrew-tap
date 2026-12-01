cask "app-manager" do
  version "0.2.0"
  sha256 "75ec7d4283195e32bfaf36071adc9fd7ae2fc43e063ef2c6eb8f9019c888995b"

  url "https://github.com/afaqhaider/app-manager-releases/releases/download/v#{version}/App-Manager-#{version}-arm64.dmg"
  name "App Manager"
  desc "Manage App Store, Google Play and Firebase releases"
  homepage "https://sscodeaxis.com/app-manager"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "App Manager.app"

  zap trash: [
    "~/Library/Application Support/App Manager",
    "~/Library/Preferences/com.appmanager.desktop.plist",
    "~/Library/Logs/App Manager",
  ]
end
