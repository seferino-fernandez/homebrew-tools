class Profilarr < Formula
  desc "Profilarr from the terminal"
  homepage "https://github.com/seferino-fernandez/profilarr-rs"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.1/profilarr-aarch64-apple-darwin.tar.gz"
      sha256 "109d3fae372e00000a84c4c9ed1a697aaee3fa8112c567e995038c15c6bc69e2"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.1/profilarr-x86_64-apple-darwin.tar.gz"
      sha256 "44df206c6dec3b8cf0501b6c162cba7ec1adc591affa90cfc95d2aa41079250b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.1/profilarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea6d8b35ed3615711230d4939db5e43e632db0cba3ad080546b38fdbb2794645"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.1/profilarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33592ded85c367ab0f7e9048f3cf7d37db94322feace69cb7479d0997b6c31b9"
    end
  end

  def install
    bin.install "profilarr"
    generate_completions_from_executable(bin/"profilarr", "completions")
    system bin/"profilarr", "man", man1
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/profilarr --version")
  end
end
