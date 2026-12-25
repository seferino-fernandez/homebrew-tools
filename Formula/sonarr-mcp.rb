class SonarrMcp < Formula
  desc "MCP server exposing the Sonarr API"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.3.0/sonarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "79998a025d507494f4107b6948164303afc8a2a2dd34f124fc62330dc67c6326"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.3.0/sonarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "e6403a9df11bd3138b880413fe5a1b22138cf223a6bc1b2e0d05336aed73bd47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.3.0/sonarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44b9d5551cebe1a5e5cd802bbef02ba8f79f7bc20e18ddf986ac3164d6cff3b3"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.3.0/sonarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86747f90bcf79d7954bcb367ff9bcae96625bb84f9179fb65d5a9c7259783642"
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
