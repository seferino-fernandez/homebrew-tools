class Bazarr < Formula
  desc "Bazarr from the terminal"
  homepage "https://github.com/seferino-fernandez/bazarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.1.0/bazarr-aarch64-apple-darwin.tar.gz"
      sha256 "de8413511e99fb7df4e81955d37f6988c6ee24078ca5b8dba3675849312bb922"
    else
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.1.0/bazarr-x86_64-apple-darwin.tar.gz"
      sha256 "d8517e50537380f88b7fbf767ba7ae528c2ee879012cbfcce777c0d142e0c224"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.1.0/bazarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45ee4e54b20ba544482a997c387bfb9d48eb5fc42f1a9351c9a10589688ee4a9"
    else
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.1.0/bazarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00a7ef712a51576cad2cf438d8ed81ede697c6033f6948b35a9245cc67aaacc9"
    end
  end

  def install
    bin.install "bazarr"
    generate_completions_from_executable(bin/"bazarr", "completions")
    system bin/"bazarr", "man", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bazarr --version")
  end
end
