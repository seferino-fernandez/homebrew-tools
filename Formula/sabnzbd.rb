class Sabnzbd < Formula
  desc "SABnzbd from the terminal"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.1.0/sabnzbd-aarch64-apple-darwin.tar.gz"
      sha256 "2ca9b845e984ab9aab839d6024c10993f9bb1575f9b5e1a157aed4ae46f5af0f"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.1.0/sabnzbd-x86_64-apple-darwin.tar.gz"
      sha256 "77f2b70c7d6f4227102296dc908f42f35db9c05ec1d1ac2c23e3ba808eef1a75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.1.0/sabnzbd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d05545e4cdbfb812d6ec630d791b5e3d78640ea705752faf67d3747ffa53b9d8"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.1.0/sabnzbd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "925ffcc2a5a28f3bab5695640dbb8ec984ec15314d3add10a7497e3a007ea80f"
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
