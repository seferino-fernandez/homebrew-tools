class SabnzbdMcp < Formula
  desc "MCP server exposing the SABnzbd API"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.1.0/sabnzbd-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "28871341eed30d0c37402d6f13b93635ebab441b665506c9cca05cbad925ff9e"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.1.0/sabnzbd-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "4ccaf6086075d6285f4eca20e1b605ce19f5ab91564a2cf2c6780fb2eadaeac7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.1.0/sabnzbd-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a72ed2516882e50d4e37592c5739e595eb152b440478829f0224f161bbf6f5f"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.1.0/sabnzbd-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efc44c96a0e431c01adf92f021e012180c7d6fc81f17aafa45b91dac2679a25c"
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
