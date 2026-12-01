cask "plexo" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "c44ecbff55d6b6b905cda09320b1f8559a0016e976ef9a69d05f10174b2674ba",
         intel: "6dd30d7804c6120b63c28eed750f634e15dd4720123b781d78d7391b19f01099"

  url "https://github.com/anmolkapil/plexo/releases/download/v#{version}/plexo-#{version}-#{arch}.dmg"
  name "Plexo"
  desc "Download manager that uses multiple connections in parallel"
  homepage "https://github.com/anmolkapil/plexo"

  livecheck do
    url :url
    regex(/\A v? (\d+(?:\.\d+)+ (?: -rc\.\d+ )? ) \z/ix)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Plexo.app"

  zap trash: [
    "~/Library/Application Support/Plexo",
    "~/Library/Caches/com.plexo.app",
    "~/Library/Caches/com.plexo.app.ShipIt",
    "~/Library/Logs/Plexo",
    "~/Library/Preferences/com.plexo.app.plist",
    "~/Library/Saved Application State/com.plexo.app.savedState",
  ]
end
