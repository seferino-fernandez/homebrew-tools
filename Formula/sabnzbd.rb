class Sabnzbd < Formula
  desc "SABnzbd from the terminal"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.1/sabnzbd-aarch64-apple-darwin.tar.gz"
      sha256 "3f653aefda555deded9782562e0802a1652189ff54a9ae8019fa1e8d486649f4"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.1/sabnzbd-x86_64-apple-darwin.tar.gz"
      sha256 "b11292b361402c62f8109d56deb1774d45d3dc371db2d17715d5d649ade9676b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.1/sabnzbd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96d3bc44a7eeaa0baea178d5ed7760f91b08fd3584ee640274d07487e9b33f0e"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.1/sabnzbd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05e15c9bac03f85dd01062cb3a0db0317388211b5e930e558c20611ab12dfabf"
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
