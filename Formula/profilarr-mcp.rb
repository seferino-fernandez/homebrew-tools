class ProfilarrMcp < Formula
  desc "MCP server exposing the Profilarr API"
  homepage "https://github.com/seferino-fernandez/profilarr-rs"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.1/profilarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "72eb7875284eba18b50eb846c412ac16affbff9346462336559eac8b26121d3c"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.1/profilarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "b881256e04dc74eef798ecb834928f03d60342af371f001c116799b1a3f87b96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.1/profilarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e013bb6ffa57405b024e1462cae21df5b5f992c6ed7ebc151910a417d1dd620c"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.1/profilarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43fe4e4329000699b4e8e90f3196342f56a4eaa85166db375397c5bc0dd7bdc5"
    end
  end

  def install
    bin.install "profilarr-mcp"
    generate_completions_from_executable(bin/"profilarr-mcp", "completions")
    system bin/"profilarr-mcp", "man", man1
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/profilarr-mcp --version")
  end
end
