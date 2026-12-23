class Truenas < Formula
  desc "TrueNAS from the terminal"
  homepage "https://github.com/seferino-fernandez/truenas-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.1.0/truenas-aarch64-apple-darwin.tar.gz"
      sha256 "29e2ac6440522cb73725977a11ae6c97bcb5746ff3eeee3ae21c44120b1f7e62"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.1.0/truenas-x86_64-apple-darwin.tar.gz"
      sha256 "7d437b06e6f42feb0b1b0b77d9d83c244915361420bc017caafdc98c941bd4e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.1.0/truenas-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55acc909f9cb5ef0ed69f42299d5154229443bf3fba39d5035f89a79184c44e6"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.1.0/truenas-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a5bdbb1100ba1fc8814c3863a1ec4d6a7265ab187738f65366077e9d8f01b318"
    end
  end

  def install
    bin.install "truenas"
    generate_completions_from_executable(bin/"truenas", "completions")
    man_dir = buildpath/"man"
    system bin/"truenas", "man", man_dir
    man1.install Dir[man_dir/"*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/truenas --version")
  end
end
