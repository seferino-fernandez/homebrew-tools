class NoaaWeatherMcp < Formula
  desc "MCP server for the NOAA Weather API"
  homepage "https://github.com/seferino-fernandez/noaa_weather"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      # macOS Intel (x86_64) binary
      url "https://github.com/seferino-fernandez/noaa_weather/releases/download/v3.0.0/noaa-weather-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "f20b376b0d0734f5e16b1c061e69ca9c66dc1e6cfeebeba849033614cfa852c2"
    end
    if Hardware::CPU.arm?
      # macOS Apple Silicon (aarch64) binary
      url "https://github.com/seferino-fernandez/noaa_weather/releases/download/v3.0.0/noaa-weather-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "69f1db91fa98feabf39a2d9bbd3ebf2e62cb95b8f41f9439de8b848bdd79f96f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      # Linux x86_64 binary
      url "https://github.com/seferino-fernandez/noaa_weather/releases/download/v3.0.0/noaa-weather-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6aaf2b5351b0c82c4563c38ea5d6205ccb185d882dde538d4823eb366ea27e6d"
    end
    if Hardware::CPU.arm?
      # Linux ARM binary
      url "https://github.com/seferino-fernandez/noaa_weather/releases/download/v3.0.0/noaa-weather-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85185f310861fbcb25ed351f6580ca5dfbdfd25c2998df5aaa3d38ffc661a83f"
    end
  end

  def install
    bin.install "noaa-weather-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noaa-weather-mcp --version")
  end
end
