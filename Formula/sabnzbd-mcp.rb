class SabnzbdMcp < Formula
  desc "MCP server exposing the SABnzbd API"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.1/sabnzbd-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "fc5d2ff908d51cd722b088ce7ffb824e1020e9689c40e5ca81b01b64589dd8cc"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.1/sabnzbd-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "93cb5c56e570fdf48f9a7f7e63ea293961d7361bf61b30c440bd7f8334066692"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.1/sabnzbd-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a04f757c8be9a1f433c2596bfa90c270ce1295576eae8da11d058ebc00d20331"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.1/sabnzbd-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "576618287b8c9e462df9835676d8acf3d1ac29809fae63db7901bf1c2e3e06e5"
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
