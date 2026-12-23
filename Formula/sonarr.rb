class Sonarr < Formula
  desc "Sonarr from the terminal"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.2/sonarr-aarch64-apple-darwin.tar.gz"
      sha256 "26d2b94996856bcc54f3bb6105d459b627b1889654acdde2a08b0e2fca3b8fb6"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.2/sonarr-x86_64-apple-darwin.tar.gz"
      sha256 "3b4fee54ebc28e79d96e15706875284f5a2c1eae9beeb17fee2552c5c96c139e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.2/sonarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc8cd8b21f5359264b5089c1e03eea495a15561954857f06bc687541fff94e61"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.2/sonarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb0bb086bdfe91d5c612236da0f746e2ef9919a0733164ef182762323cf77642"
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
