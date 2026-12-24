class SonarrMcp < Formula
  desc "MCP server exposing the Sonarr API"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.2.0/sonarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "fd2faa701b81d318da5cd80e0614b431f3a2e335f634b2ff496332274df37142"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.2.0/sonarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "d888b1d2d997c33fd126c897826314df5e70c2ea55b0f76dc377b0d2d24bda54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.2.0/sonarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba4849dc7220eb2d2b77a73d21fb1807d485952042724c924fe2117716fb26ec"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.2.0/sonarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dac9a928737fcf5b18fb23a205247f21f3225535a8a4b25b6fce4a5b7b690ff0"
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
