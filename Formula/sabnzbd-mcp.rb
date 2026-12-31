class SabnzbdMcp < Formula
  desc "MCP server exposing the SABnzbd API"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.0/sabnzbd-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "3df6c43934042e88b49f0923914bc4fcd0994b3a946cb0ac2b06141786365df5"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.0/sabnzbd-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "c9eef2fff8e5c8894cdda79855863bafb98fcfcdab6a419e87c7b078248e8e8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.0/sabnzbd-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0b4037c4945f54b7226e0c6dbd483ffbef7529bf9ac30ed4d6cbdaa97d0d2df"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.0/sabnzbd-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15be7d9e2cf980f5f89a61c827849be2d7f2bf7104c26a7044d763c584d0e8d8"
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
