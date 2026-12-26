class Sabnzbd < Formula
  desc "SABnzbd from the terminal"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.1/sabnzbd-aarch64-apple-darwin.tar.gz"
      sha256 "80947129e3872d0945cdd999fa13f785ac49eb7be4ee44e75eab6e67273dc8ee"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.1/sabnzbd-x86_64-apple-darwin.tar.gz"
      sha256 "67c9c632ba9ff253ba51699fd45ca1b7ef3d1b2d38034f5cffefb96aef3cb473"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.1/sabnzbd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e63f85dfcf35b97b3cf9326eab4bb013c59e59b9402b104155e5182e184b0336"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.1/sabnzbd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38e763ff16baba02ed75b0f0faaf97fa6e1aa59175a48f39fbfb4e64e7cec9ee"
    end
  end

  def install
    bin.install "sabnzbd"
    generate_completions_from_executable(bin/"sabnzbd", "completions")
    system bin/"sabnzbd", "man", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sabnzbd --version")
  end
end
