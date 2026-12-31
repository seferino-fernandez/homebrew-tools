class SabnzbdMcp < Formula
  desc "MCP server exposing the SABnzbd API"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.4.0/sabnzbd-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "19e9e5a9abf32f6f0a51f9760d36d0d988444124bbff66d359e5a28e1cbdc678"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.4.0/sabnzbd-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "6fb2f95493d040d7515b21a784d7b3ba82c2a9e4cf5972b76ca77389ce58657f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.4.0/sabnzbd-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5dad5c464760076d0fc7346d84e0f48d3d39e904c7c7884d649aaaad594b79fa"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.4.0/sabnzbd-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86d15837b572dbb5caaf385f19569b3fa1b77611dc121b19b1243b774af41b56"
    end
  end

  def install
    bin.install "sabnzbd-mcp"
    generate_completions_from_executable(bin/"sabnzbd-mcp", "completions")
    system bin/"sabnzbd-mcp", "man", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sabnzbd-mcp --version")
  end
end
