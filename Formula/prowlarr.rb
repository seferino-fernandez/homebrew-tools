class Prowlarr < Formula
  desc "Prowlarr from the terminal"
  homepage "https://github.com/seferino-fernandez/prowlarr-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.1/prowlarr-aarch64-apple-darwin.tar.gz"
      sha256 "ff0d16134fa4103154588df7eb649fdd670d83d2f15a77b8bd257b4dd695a0ba"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.1/prowlarr-x86_64-apple-darwin.tar.gz"
      sha256 "90098526fe1ecd216c02ece9169bf1ac9d3af99a07891ec83472d6e302104fdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.1/prowlarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "602883db753148f536ed143f9ade872d14e7ca7260043daa81112f443f914b39"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.1/prowlarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e457e05e5cb3630ed5a53b744abb1885750c93bcab58b1c4f036de2bb828ca0"
    end
  end

  def install
    bin.install "prowlarr"
    generate_completions_from_executable(bin/"prowlarr", "completions")
    system bin/"prowlarr", "man", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prowlarr --version")
  end
end
