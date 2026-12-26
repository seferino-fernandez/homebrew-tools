class RadarrMcp < Formula
  desc "MCP server exposing the Radarr API"
  homepage "https://github.com/seferino-fernandez/radarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.2.0/radarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "83f10af873e821330ee9e5c76eb20bf545bbaab3e6b2ae6646d0624e6082e55e"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.2.0/radarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "3549fe0971cd725d7b39f633d0df86f192a2dab92b7737ea7b1867d7d4b5a036"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.2.0/radarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84b1b2ed6f8f51944d2cbe0da470f3a70ad42ea30eb491d207746ca9796663f5"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.2.0/radarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cab22f47283c701fe5e3531f79105d3d40f42e3dbe6a68622254d096b8ba4a19"
    end
  end

  def install
    bin.install "radarr-mcp"
    generate_completions_from_executable(bin/"radarr-mcp", "completions")
    system bin/"radarr-mcp", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/radarr-mcp --version")
  end
end
