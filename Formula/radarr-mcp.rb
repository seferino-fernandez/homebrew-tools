class RadarrMcp < Formula
  desc "MCP server exposing the Radarr API"
  homepage "https://github.com/seferino-fernandez/radarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.0/radarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "4bded990cf5e7128df8f63f8c7776f3f20025aaa45ff4f4cd52894f9402a6169"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.0/radarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "eddb85c87921f73140998ad138c60fa948c958ec2a35a6537d5c6a991aa4f50d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.0/radarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de3059b280ce4d0219ba37f7529744bfe04028d39b5ca809320433dd13258227"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.0/radarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "acf9e19fb1e67d62e69331a96db2af731d3756d198c1558676dda27cb93a09a3"
    end
  end

  def install
    bin.install "radarr-mcp"
    generate_completions_from_executable(bin/"radarr-mcp", "completions")
    system bin/"radarr-mcp", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/radarr-mcp --version")
  end
end
