class SonarrMcp < Formula
  desc "MCP server exposing the Sonarr API"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.3/sonarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "0c3a53a66236b1141021a6061311f25c00f849b64da4a54248fbc91f27913276"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.3/sonarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "ad35703d26ad50b99daf1bc66a6f055b247f43fdf8eceac70004a259e601108c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.3/sonarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6978cf8b869493b2c2cbf372f580a5f2091e925652a0537010ba2dd99bc02778"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.3/sonarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a837f23c6e141dd0515aab40780a94556458c5fabb82b8edf84cfb42d862d6cd"
    end
  end

  def install
    bin.install "sonarr-mcp"
    generate_completions_from_executable(bin/"sonarr-mcp", "completions")
    system bin/"sonarr-mcp", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sonarr-mcp --version")
  end
end
