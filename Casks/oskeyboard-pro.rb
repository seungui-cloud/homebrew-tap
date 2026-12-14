cask "oskeyboard-pro" do
  version "1.1.0"
  sha256 "7d21e5e497fe9ec41e2db38caaa1dd51e9ffe4c933924521cda14a48b9baf2d3"

  url "https://github.com/seungui-cloud/oskeyboard-pro-mac/releases/download/v#{version}/OSKeyboardPRO-#{version}.zip"
  name "OS키보드 PRO"
  desc "Share clipboard and files between Galaxy (OS키보드 PRO) and Mac"
  homepage "https://github.com/seungui-cloud/oskeyboard-pro-mac"

  depends_on macos: ">= :ventura"

  app "OS키보드 PRO.app"

  uninstall quit: "app.iksuk.pro.mac"

  zap trash: [
    "~/Library/Application Support/OSKeyboardPRO",
    "~/Library/Preferences/app.iksuk.pro.mac.plist",
  ]
end
