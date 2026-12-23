class ProwlarrMcp < Formula
  desc "MCP server exposing the Prowlarr API"
  homepage "https://github.com/seferino-fernandez/prowlarr-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.1/prowlarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "11ff06d49098a89b5f9ed40d9eb539b487ecb54354de1d20fc802edb8dbd38e6"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.1/prowlarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "eb81e7678769b86cc517b3c4316bffe33f5093a59270efda582f119028a191f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.1/prowlarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01dec0e3ab1ed9cc73abc078ab10463bb405ebff63c9e0a166e922aec424a14f"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.1/prowlarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18ec12105c9ca06d000bbcceb9db2f9a8bf51c9c5e51af2a7e4a5bdeb8b4013e"
    end
  end

  def install
    bin.install "prowlarr-mcp"
    generate_completions_from_executable(bin/"prowlarr-mcp", "completions")
    system bin/"prowlarr-mcp", "man", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prowlarr-mcp --version")
  end
end
