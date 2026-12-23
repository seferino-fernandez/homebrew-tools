class Radarr < Formula
  desc "Radarr from the terminal"
  homepage "https://github.com/seferino-fernandez/radarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.0/radarr-aarch64-apple-darwin.tar.gz"
      sha256 "df22148dfc4d68ea5bfc010745a681bbf1ad057fab88dc0584c1837fd5132d8b"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.0/radarr-x86_64-apple-darwin.tar.gz"
      sha256 "9991a7e2284d6071eb13d3b706f2717a0392dcbcc83185b950058c0f9db8fd84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.0/radarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68ea101673d4bf3e4f56f12fe579adcf33bf47550dfd315f9ac0af9f362eb411"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.1.0/radarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f38793fe4515b0f267e154f441df37ace0d21c9705096d5e3d727e18f5dbc455"
    end
  end

  def install
    bin.install "radarr"
    generate_completions_from_executable(bin/"radarr", "completions")
    system bin/"radarr", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/radarr --version")
  end
end
