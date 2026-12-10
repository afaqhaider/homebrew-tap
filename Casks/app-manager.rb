cask "app-manager" do
  version "0.5.0"
  sha256 "a7685552f617795cac7fa9e2b80a344d37a665e11173077100888a066680d440"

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
