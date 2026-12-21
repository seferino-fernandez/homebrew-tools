class SonarrMcp < Formula
  desc "MCP server exposing the Sonarr API"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.1/sonarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "bec08dfc9fc7bfcfaf0e1d7ffd8b8ceca2ec64ce6364e8d69eaeff4066d05add"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.1/sonarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "06d490ceaef88e6423a4e17d04d7032b427df8c83f8054c715b9acf2b7f38018"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.1/sonarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7db82d3e123f6cc3b0a1c16a9dc202cccf46dcff371f5ce2c45b2372a4a08079"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.1/sonarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4543d57d26434d4698c849e3e144a731fa35dcb0848fd87aa2cbbb508ecd2260"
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
