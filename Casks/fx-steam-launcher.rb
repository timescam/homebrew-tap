cask "fx-steam-launcher" do
  version "1.11.1"
  sha256 "b4dfad8968c1096d2de85066734adcf921d807a81dcc1e31abdbfd5eaf9cbc0e"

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
