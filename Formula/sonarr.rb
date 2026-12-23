class Sonarr < Formula
  desc "Sonarr from the terminal"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.3/sonarr-aarch64-apple-darwin.tar.gz"
      sha256 "f8ab18d67ccbfa2ae25b6faf180b85a61cc686354c26c9ea1f38f7b79e5f9ad9"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.3/sonarr-x86_64-apple-darwin.tar.gz"
      sha256 "cc9e34181ce4c989e56869929c5281430219f526ad03cc47867a5009f34d2ed4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.3/sonarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8b618040b81f243956c9a0a9a4a448803a2e8024f1c0ba4f0f260fb3d759689"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.3/sonarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "470232eabfcaa058154dd2291517498baa94b9507c8e8d41d7b160f414eca8c5"
    end
  end

  def install
    bin.install "sonarr"
    generate_completions_from_executable(bin/"sonarr", "completions")
    system bin/"sonarr", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sonarr --version")
  end
end
