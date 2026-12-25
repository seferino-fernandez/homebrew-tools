class Profilarr < Formula
  desc "Profilarr from the terminal"
  homepage "https://github.com/seferino-fernandez/profilarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.0/profilarr-aarch64-apple-darwin.tar.gz"
      sha256 "6bd4f28a767445ff30f6d5d72df9472d99f916fd9e79aeda86dc4c01ab7a656c"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.0/profilarr-x86_64-apple-darwin.tar.gz"
      sha256 "1e849d706e84ff30afb898ddf8cdfa18cc17172e2fc9266d6baf9713b9b4f8f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.0/profilarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a26c2e5cba01c08caff1a527f369b5e0f4c5258185b15bee86a6c8ae20a7876"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.0/profilarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33a3f80497a0bdb5443994463fa77812eb79e11980978aa239eac7ea63bc723b"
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
