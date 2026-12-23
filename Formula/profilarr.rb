class Profilarr < Formula
  desc "Profilarr from the terminal"
  homepage "https://github.com/seferino-fernandez/profilarr-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.1/profilarr-aarch64-apple-darwin.tar.gz"
      sha256 "49fa0c048912dbdca66d8b7cae8d85ae08e100fdf61c2b08c281fcf7bdc85e18"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.1/profilarr-x86_64-apple-darwin.tar.gz"
      sha256 "0d83c6dc96f5440af8ca8604955ce6b78031fabfbafa846c2f9e926ddd648cc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.1/profilarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0bf51480cd4528f6094028516671f0ae9d9d540049fde0717bd12683b6183da9"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.1/profilarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c4961911c63321e51a0acfe9c10013c8b46c42d49f09019f3947dd65ea17996"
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
