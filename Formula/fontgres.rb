class Fontgres < Formula
  desc "Query installed fonts from the terminal"
  homepage "https://github.com/seferino-fernandez/fontgres"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/seferino-fernandez/fontgres/releases/download/v0.4.1/fontgres-x86_64-apple-darwin.tar.gz"
      sha256 "35e63937f582585e08f820bb11ff2e929213b87cac837d5ac68fa5dfeff4630d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/fontgres/releases/download/v0.4.1/fontgres-aarch64-apple-darwin.tar.gz"
      sha256 "496906f99a656804c8cb3ad8aaa61c025b8256450a769f3a668b0d97f1f2bb71"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/seferino-fernandez/fontgres/releases/download/v0.4.1/fontgres-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62a76938c8e1a1a3624d98f5f986f9ff41fc1a2222c8cecf6f5309ed77054221"
    end
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/fontgres/releases/download/v0.4.1/fontgres-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69fae6b3af058be319f1a3f2cdc039939fa2b59044118bcb88805789fcad54c8"
    end
  end

  def install
    bin.install "fontgres"
    generate_completions_from_executable(bin/"fontgres", "completions")
    system bin/"fontgres", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fontgres --version")
  end
end
