class Radarr < Formula
  desc "Radarr from the terminal"
  homepage "https://github.com/seferino-fernandez/radarr-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.1/radarr-aarch64-apple-darwin.tar.gz"
      sha256 "12216a07a5b7cfed3778592f9d67fae48716edd62916a9120a070a5f4f9107fd"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.1/radarr-x86_64-apple-darwin.tar.gz"
      sha256 "a76f9a6015643ae630a7aef630d505e6fe8e1c3efaca649c52004c250947c4b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.1/radarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e193f1400bda3c144d2a3675aa88bc3ded91c75bd97b967415c8e0157a0d0e9"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.1/radarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fcf4e6c8e6ffa13fe090e4e46c0e5a81ab45ca1deb5a010648ff75ee2754355f"
    end
  end

  def install
    bin.install "radarr"
    generate_completions_from_executable(bin/"radarr", "completions")
    system bin/"radarr", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/radarr --version")
  end
end
