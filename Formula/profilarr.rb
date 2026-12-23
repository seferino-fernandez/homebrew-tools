class Profilarr < Formula
  desc "Profilarr from the terminal"
  homepage "https://github.com/seferino-fernandez/profilarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.0/profilarr-aarch64-apple-darwin.tar.gz"
      sha256 "e670b0987f438e1451d4b58f8dffd9d2a1e59647323cd3b46711239c44fb7a48"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.0/profilarr-x86_64-apple-darwin.tar.gz"
      sha256 "a2301e7f77af9e3e8bdd35c36fe3dcea0d63fe25ec232286786a12dee207481b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.0/profilarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "014af4ef46dc2e9ac08c3ca6c80e2f7afd0922c9e03fa8d74c5b93f04ff81765"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.0/profilarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e92ec1ea1c5293552b6ee6d491c2f50325b4a941ca115efc6e47fce12a47f1bc"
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
