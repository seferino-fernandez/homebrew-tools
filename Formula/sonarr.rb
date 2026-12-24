class Sonarr < Formula
  desc "Sonarr from the terminal"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.2.0/sonarr-aarch64-apple-darwin.tar.gz"
      sha256 "df8575690b1fe64b9d70a29f8b2674ee9f6281f7616197280ee21c2875e85e1d"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.2.0/sonarr-x86_64-apple-darwin.tar.gz"
      sha256 "d505d4827e9fdc5adb13a0118f1e9348f8c378b6378dfc9164c52576d3de2fba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.2.0/sonarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f2d14a8a7f91c467c50bc97d561a809f13304df1fe7ecdd463d20e7e294e0ead"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.2.0/sonarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6f064a0fa4b7a92ae26b4be06f73fd15dfd30ada61f0c0271b3ba7f3b1b5f34"
    end
  end

  def install
    bin.install "sonarr"
    generate_completions_from_executable(bin/"sonarr", "completions")
    system bin/"sonarr", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sonarr --version")
  end
end
