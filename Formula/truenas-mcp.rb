class TruenasMcp < Formula
  desc "MCP server exposing the TrueNAS API"
  homepage "https://github.com/seferino-fernandez/truenas-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.1.0/truenas-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "6b88f16ecdcb1e8ddda6051d9f1354a641546f57a28c12e19daba7c8360b3699"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.1.0/truenas-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "17dfeb940844d4b1b6ac89986eda91ac815fb7cfc587fbeb34c408e5286b3a70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.1.0/truenas-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e003f3c0c270b68a69a63aac62cb5f2f1932624cdcf5ef0080c9d3b65b80f76d"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.1.0/truenas-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8f1c2271d719314a08b20f81a4943395637ac7e49561159a9b292997c2b6b7f"
    end
  end

  def install
    bin.install "truenas-mcp"
    generate_completions_from_executable(bin/"truenas-mcp", "completions")
    man_dir = buildpath/"man"
    system bin/"truenas-mcp", "man", man_dir
    man1.install Dir[man_dir/"*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/truenas-mcp --version")
  end
end
