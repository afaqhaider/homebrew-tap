cask "app-manager" do
  version "0.5.2"
  sha256 "411791f3758a313d7c23db962f06de512d4ddfe922b448bf94c1aca7279ea219"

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
  binary "#{appdir}/App Manager.app/Contents/Resources/appman"

  zap trash: [
    "~/Library/Application Support/App Manager",
    "~/Library/Preferences/com.appmanager.desktop.plist",
    "~/Library/Logs/App Manager",
  ]
end
