class SabnzbdMcp < Formula
  desc "MCP server exposing the SABnzbd API"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.1/sabnzbd-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "4217f1cc0a611d2d72bd37a2b4ad64a3188ff60d3546b2d25508073f6c62205c"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.1/sabnzbd-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "22a54e823a2dce97536c08200164b9088c9745acd8bff89a8c17f0e285b53537"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.1/sabnzbd-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b4099c877cd9efe58b9dd842453427a56f584272df6ad7261c5547d753aa071"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.1/sabnzbd-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b55a6810c1bd0cadd381fa26d8231bd473cf0db56bd0061dcea90087fc66a33f"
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
