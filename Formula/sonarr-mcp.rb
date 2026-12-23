class SonarrMcp < Formula
  desc "MCP server exposing the Sonarr API"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.2/sonarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "2c7c18159b7fdf8537399ac455471fa9e1e2b90621b50d32b9fdb4194448c505"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.2/sonarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "c9fc4d79d6070535f81a6a65f9b035d82fafc3ec0e0c50917d19f9220dad5664"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.2/sonarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fceabb820dd4c0836632cb69860f8b264c60a4d7fe5847168fa18100ac84d6ef"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.1.2/sonarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a33f886c182da7c50c82777587a72cb507a69785fec04b790a53ba1d17ccfc05"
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
