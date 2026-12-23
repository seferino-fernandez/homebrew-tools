class BazarrMcp < Formula
  desc "MCP server exposing the Bazarr API"
  homepage "https://github.com/seferino-fernandez/bazarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.1.0/bazarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "e3aa0a4f6f0f9887db0d085c3f3320483d869872c29ea1e140f74a0757607917"
    else
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.1.0/bazarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "7453395f7126ff332f57e930eb97b667192670a483622a7c1e867a6c7c49ce7b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.1.0/bazarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09c5afe5201635476ffda58a227c0eacd6ce490e47e0706b7f5ffacc5e808431"
    else
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.1.0/bazarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d401d1dcebd6ff167fe1b0c1176a547dc6f4889ea5c1b31123270493d33bfb7"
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
