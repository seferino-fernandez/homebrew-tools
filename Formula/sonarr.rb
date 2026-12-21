class Sonarr < Formula
  desc "Sonarr from the terminal"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.0/sonarr-aarch64-apple-darwin.tar.gz"
      sha256 "c9ca8b21516091af38e2ddf23554143419817d3f4c1903d4a34bc4797d97786c"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.0/sonarr-x86_64-apple-darwin.tar.gz"
      sha256 "820b645bc4c0280827ae69c8f514dd2eb3e7cbb32cbc4a3c471835e013d71e43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.0/sonarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2f472d944e2b2749be6c7c73204e35ba51c0a37dec16ed922b645feef3a7cb3"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.0/sonarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "011e09c23d405e795a274a353b84f68048a3960b8b62d42abe26fd2b90a57ac2"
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
