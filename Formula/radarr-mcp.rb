class RadarrMcp < Formula
  desc "MCP server exposing the Radarr API"
  homepage "https://github.com/seferino-fernandez/radarr-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.1/radarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "8e82c64f522cb19c81de51910518af8048a5052182f6309beb9573c49c904a7a"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.1/radarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "cceba4d88b930c563d4d0b6beb8ee8c462bec31c965e3409e0c5615d89535886"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.1/radarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90d29f1a615de99444cd4cb3ebeb1c983c64e9eb975cb5fb933aa8120d799d0c"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.1/radarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f07e438f41240c2a24a19d665443e3326ca87683e69921db996283b9d1c6706"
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
