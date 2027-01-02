class GopeedWeb < Formula
  desc "A modern download manager that supports all platforms. Built with Golang and Flutter."
  homepage "https://github.com/GopeedLab/gopeed"
  version "2.1.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_arm do
    url "https://github.com/GopeedLab/gopeed/releases/download/v#{version}/gopeed-web-v#{version}-macos-arm64.zip"
    sha256 "7b3b0dc820d0300b1005bf7208e22532253f5c42cbdecc7c7643711e9f72e983"
  end

  on_intel do
    url "https://github.com/GopeedLab/gopeed/releases/download/v#{version}/gopeed-web-v#{version}-macos-amd64.zip"
    sha256 "3a27abdb227700ceb6360a8ce877d323f1c9ec617e1fff0d1cac11af3f8fcd17"
  end

  def install
    bin.install "gopeed" => "gopeed-web"
    (var/"gopeed-web").mkpath
  end

  def caveats
    <<~EOS
      Example config (~/.config/gopeed.json):
        {
          "address": "0.0.0.0",
          "storageDir": "~/Downloads"
        }
      Web UI: http://localhost:9999
    EOS
  end

  service do
    run [bin/"gopeed-web", "-c", "~/.config/gopeed.json"]
    keep_alive true
    launch_only_once true
    working_dir var/"gopeed-web"
    process_type :background
  end

  test do
    system "#{bin}/gopeed-web", "-h"
  end
end
