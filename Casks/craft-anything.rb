cask "craft-anything" do
  version "0.7.0"
  sha256 "4a0dcc3b03639fc0d35533f17b4d8277f7bb1559eba5aa99966f7a651c20759a"

  url "https://github.com/storytold/craft-anything/releases/download/v#{version}/craft-anything-#{version}-macos-universal.dmg"
  name "Craft Anything"
  desc "Study websites, apps and games, then rebuild them with AI"
  homepage "https://getartcraft.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Craft Anything.app"
  binary "#{appdir}/Craft Anything.app/Contents/MacOS/craft-anything-cli"
end
