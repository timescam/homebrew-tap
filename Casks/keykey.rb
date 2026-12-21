cask "keykey" do
  version "1.0.21"
  sha256 "06128ed8c9f8010383181c79cd6dac2b0579907fe994960506b8a12fc7d03c0e"

  url "https://github.com/keithligh/KeyKeyMac/releases/download/v#{version}/KeyKeyMac-#{version}.pkg"
  name "KeyKey"
  desc "Cantonese-first Traditional Chinese input method"
  homepage "https://github.com/keithligh/KeyKeyMac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  pkg "KeyKeyMac-#{version}.pkg"

  uninstall pkgutil: "com.keithli.inputmethod.KeyKey.pkg",
            delete:  [
              "/Library/Input Methods/KeyKey.app",
              "~/Library/Input Methods/KeyKey.app",
            ]

  caveats <<~EOS
    KeyKey installs the input method into your user Library/Input Methods folder.
    Install from a logged-in desktop session (not over SSH as root only).

    Enable KeyKey under System Settings → Keyboard → Input Sources.
    User phrases and preferences in ~/Library/Application Support/KeyKey are preserved on upgrade.
  EOS
end
