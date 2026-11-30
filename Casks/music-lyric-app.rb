cask "music-lyric-app" do
  arch arm: "arm64", intel: "x64"

  version "8.1"
  sha256 arm:   "aa8f674e9041ad96d53782adc513c1e47d0425afc455d8c5504d7e5be2694b51",
         intel: "b0cb5e2271cfef4be2347535fe1b236779dff66ce6c59b4d2ff40a53c9310dd7"

  # shortcut: assets are MusicLyricApp-#{version}.0, tags stay v#{version}; change if they match
  url "https://github.com/jitwxs/163MusicLyrics/releases/download/v#{version}/MusicLyricApp-#{version}.0-osx-#{arch}.tar.gz"
  name "MusicLyricApp"
  desc "NetEase Cloud and QQ Music lyrics tool"
  homepage "https://github.com/jitwxs/163MusicLyrics"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "MusicLyricApp-#{version}.0-osx-#{arch}.app", target: "MusicLyricApp.app"
end
