class BazarrMcp < Formula
  desc "MCP server exposing the Bazarr API"
  homepage "https://github.com/seferino-fernandez/bazarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.2.0/bazarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "3fefb41884a990105070cc535c7a2bf2686faae3cdcbc9b9d760160d0ca38f51"
    else
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.2.0/bazarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "297a4f20e15f6a4b54a0c53e9fc29f80fe406fe9cf79bf383d383e02d944f5ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.2.0/bazarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11d5e418f6d591556b79948e9d7cf2d4e298709d007503977ea50e03e0de37d3"
    else
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.2.0/bazarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c4effe39a6481924e47b1f51ad6dc066b2c02aa56739c7ee15896f3696a1eb3"
    end
  end

  def install
    bin.install "bazarr-mcp"
    generate_completions_from_executable(bin/"bazarr-mcp", "completions")
    system bin/"bazarr-mcp", "man", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bazarr-mcp --version")
  end
end
