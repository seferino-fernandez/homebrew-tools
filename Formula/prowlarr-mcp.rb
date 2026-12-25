class ProwlarrMcp < Formula
  desc "MCP server exposing the Prowlarr API"
  homepage "https://github.com/seferino-fernandez/prowlarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.2.0/prowlarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "ceb7217c096ad4cfde2707314661d0a0839260c1f435ed4c981ceb86c2ed2541"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.2.0/prowlarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "a66d62b4ef75681485000f9ffde958ec0ae5edc9a45fceb82302594074df8d1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.2.0/prowlarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2a69357e6788eca598b27457baf9e2adf4c484bd10b9672e0abf15a321506b6"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.2.0/prowlarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48fdbb70ecd8e67edb770118f997b32ff7a6262479f7eb9f0d42f1cf470b9afe"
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
