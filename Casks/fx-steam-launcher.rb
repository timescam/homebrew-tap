cask "fx-steam-launcher" do
  version "1.15.2"
  sha256 "9671ca77abd2d430bfea05d849f8ad3514b43712977d2c9f09790421daf5981e"

  url "https://github.com/fxgl/steamac/releases/download/v#{version}/FX-Steam-Launcher-#{version}.dmg"
  name "FX Steam Launcher"
  desc "Valve ARM64 SteamOS in a lightweight VM on Apple Silicon"
  homepage "https://fxgl.github.io/steamac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "FX Steam Launcher.app"
end
