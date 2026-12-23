class ProwlarrMcp < Formula
  desc "MCP server exposing the Prowlarr API"
  homepage "https://github.com/seferino-fernandez/prowlarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.0/prowlarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "08a373068136391832f5cd6e2e4aa45a26c5d486ab0adab779254f3ccdaa7f9e"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.0/prowlarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "e06c5ae43e98fcdcb8331bed6c8cbe8db7dd796ce17be8d83ed1e60b7580d9ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.0/prowlarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30840de031e579269bb5b399679ef4055970ccf4745dfae9d8481a58c61b884b"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.0/prowlarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c55b5b1f0ae54c7bfd5a443467dfeed057d6b9e0ce9f4c00ebe9de7a0fd36e67"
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
