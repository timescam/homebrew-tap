cask "craft-anything" do
  version "0.8.0"
  sha256 "bbf2a9b03d6c37aa0748eff97c37aa2ac2a0a656f8b16bf69e37daba7036b51e"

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
