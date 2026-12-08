class NoaaWeather < Formula
  desc "CLI for the NOAA Weather API"
  homepage "https://github.com/seferino-fernandez/noaa_weather"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      # macOS Intel (x86_64) binary
      url "https://github.com/seferino-fernandez/noaa_weather/releases/download/v3.0.0/noaa-weather-x86_64-apple-darwin.tar.gz"
      sha256 "76732e949c49c2b1520fc3eedb6393006081f8738f5cf5be5be820cc13339a0f"
    end
    if Hardware::CPU.arm?
      # macOS Apple Silicon (aarch64) binary
      url "https://github.com/seferino-fernandez/noaa_weather/releases/download/v3.0.0/noaa-weather-aarch64-apple-darwin.tar.gz"
      sha256 "5ddc9d5c84eaf2dad133a27fef4f650820c4db0cb936876b2670757a8602729a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      # Linux x86_64 binary
      url "https://github.com/seferino-fernandez/noaa_weather/releases/download/v3.0.0/noaa-weather-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d1eeb00858ca4d8f143f2a47d928d2247847a35a74b887342cc1971784a4f23"
    end
    if Hardware::CPU.arm?
      # Linux ARM binary
      url "https://github.com/seferino-fernandez/noaa_weather/releases/download/v3.0.0/noaa-weather-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f0e607af67aabae5f235184c4322f7c40a0089284db49840a6117a3152fd6f3a"
    end
  end

  def install
    bin.install "noaa-weather"
  end

  test do
    system bin/"noaa-weather", "--version"
  end
end
