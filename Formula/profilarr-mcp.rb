class ProfilarrMcp < Formula
  desc "MCP server exposing the Profilarr API"
  homepage "https://github.com/seferino-fernandez/profilarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.0/profilarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "d253add1a1e00aa78c34b0e8e2cc1ac2634f3a25b69b4aacdacaa06cbdf8c074"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.0/profilarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "4fb157af233ca092ad50e3ae60b3d78389751498baf4ae8d0afccba12337f65a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.0/profilarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "093c8f97108169e7d7a13e171271778ddba39afc2bac00e3712a8912194f2396"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.0/profilarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f306d73c78626cbb14813705534efeaf1aeef70bed3d8c8f2f8f3154cd5bf68"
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
