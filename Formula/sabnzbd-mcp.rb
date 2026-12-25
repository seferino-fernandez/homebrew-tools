class SabnzbdMcp < Formula
  desc "MCP server exposing the SABnzbd API"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.0/sabnzbd-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "84a4c361f872b9d76c5b05562c7e9221441758c128c6637b64fa5f5e153d149e"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.0/sabnzbd-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "a584b17ca808d66df89c6861602cf7670b22baaa6f34749ec6ed485fe8db40d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.0/sabnzbd-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16277a0fd7398c07df1f85c33a2a5ab0b286a51aa82b5fcdbef2acb26adac687"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.0/sabnzbd-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17ea0999cd7d35046dcb5a4b41b46c2893c72416da2f2d76f384f4746050702e"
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
