class Sonarr < Formula
  desc "Sonarr from the terminal"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.1/sonarr-aarch64-apple-darwin.tar.gz"
      sha256 "e0431a575084fb69652ce5f118138a353aea1b662c4e3b8828f5942c9297938c"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.1/sonarr-x86_64-apple-darwin.tar.gz"
      sha256 "d3f3e53cd374af632a800bf221b2722ced63cc705bf9718c9a57536f1cb671e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.1/sonarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a466186bd2692cf95941ffc6a8e94112c01ca80374b4ab893db2fc1f0783e831"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.1/sonarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0c7ab2f4391784eb3af33dd821d4824e36ee4414ac348792a1147058862a513"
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
