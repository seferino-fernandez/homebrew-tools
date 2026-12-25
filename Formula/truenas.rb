class Truenas < Formula
  desc "TrueNAS from the terminal"
  homepage "https://github.com/seferino-fernandez/truenas-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.2.0/truenas-aarch64-apple-darwin.tar.gz"
      sha256 "211ee57c86f38fe8e8daed14b6b73ffaeedae7947453615c7e3c7ce2f615c224"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.2.0/truenas-x86_64-apple-darwin.tar.gz"
      sha256 "417ad79a9958c6bf545b71a7db5b2b31aea97b249076439cf4d2dce924504e4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.2.0/truenas-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00dc40bd0db3bea7321f4982043a87c4500fd38f1497548a15a084be27e71f51"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.2.0/truenas-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e9022843befb224bf14f74fde1eeb62f9c69e11cc0b5319b14a60594f9c3723"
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
