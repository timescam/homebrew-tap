cask "supercmd@1" do
  version "1.0.26"

  on_arm do
    sha256 "33d1fd9cfdb07cd28ccd5517a4f540a17d645aedf1cb36d9e97e4453cac45171"

    url "https://github.com/SuperCmdLabs/SuperCmd/releases/download/#{version}/SuperCmd-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "0a828f9002e6b2bd3be479d73983d5f121efb5d013f8a2f8f52fd828eed1591c"

    url "https://github.com/SuperCmdLabs/SuperCmd/releases/download/#{version}/SuperCmd-#{version}.dmg"
  end

  name "SuperCmd"
  desc "Open-source AI-native launcher"
  homepage "https://github.com/SuperCmdLabs/SuperCmd"

  livecheck do
    url :url
    regex(/^v?(1(?:\.\d+)+)$/i)
  end

  auto_updates true
  conflicts_with cask: [
    "supercmd",
    "supercmd@beta",
  ]
  depends_on macos: :monterey

  app "SuperCmd.app"

  uninstall quit: "com.supercmd.app"

  zap trash: [
    "~/Library/Application Support/com.supercmd.app",
    "~/Library/Application Support/SuperCmd",
    "~/Library/Caches/com.supercmd.app",
    "~/Library/Caches/com.supercmd.app.ShipIt",
    "~/Library/HTTPStorages/com.supercmd.app",
    "~/Library/Logs/SuperCmd",
    "~/Library/Preferences/com.supercmd.app.plist",
    "~/Library/Saved Application State/com.supercmd.app.savedState",
  ]
end
