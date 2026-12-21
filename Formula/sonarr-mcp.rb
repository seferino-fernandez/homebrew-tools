class SonarrMcp < Formula
  desc "MCP server exposing the Sonarr API"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.0/sonarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "6048d4bdd39f06d8519a08ff538aa0962dbbf573218145c5c0e1f99a1a424eb4"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.0/sonarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "d6d7c7cdbd7f9cc0573c0fec6137f67c3506820ce5f648797a891217cee80739"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.0/sonarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7ad20836cb7827af347857ff98f5efd348db0dc736a63ad844b9ed8011fb2a3"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.0/sonarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4012067ce8bdfb9b7ce4da9d46fe8d5cee6e2962683f10e8719cf07115543fc7"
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
