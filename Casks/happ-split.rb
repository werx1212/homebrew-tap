cask "happ-split" do
  arch arm: "arm64", intel: "amd64"
  version "1.6.0"
  sha256 arm:   "fb33367ff446a511f77bd1d4537f2708bf525a7eb6a91773f9b2161ccfd03d01",
         intel: "7a584bdd618202a95f5855f3f4294f919669a17f644ae8e02be0e72dcd91dc1a"

  url "https://github.com/werx1212/happ-split/releases/download/v#{version}/HappSplit-#{version}-macos-#{arch}.dmg"
  name "Happ Split"
  desc "Split tunneling for the Happ VPN client"
  homepage "https://github.com/werx1212/happ-split"

  # программа обновляется сама (с проверкой подписи релиза)
  auto_updates true

  app "Happ Split.app"

  # приложение подписано ad-hoc (без аккаунта Apple Developer): без этого macOS не даст его открыть
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Happ Split.app"]
  end

  uninstall launchctl: "org.happsplit.helper",
            quit:      "org.happsplit.app",
            delete:    [
              "/Library/LaunchDaemons/org.happsplit.helper.plist",
              "/Library/PrivilegedHelperTools/org.happsplit.helper",
              "/Library/Application Support/HappSplit",
              "/Library/Logs/HappSplit",
            ]

  zap trash: [
    "~/.config/happsplit",
    "~/Library/Application Support/HappSplit",
  ]
end
