cask "atoll" do
  version "3.1.0"
  sha256 "5325014340144d02db0ff4f1c667c9c3a2cfe84c872c4fc4847967233aeeab2b"

  url "https://github.com/Ebullioscopic/Atoll/releases/download/v#{version}/Atoll-#{version}.dmg"
  name "Atoll"
  desc "Dynamic Island utility"
  homepage "https://getatoll.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Atoll.app"
end
