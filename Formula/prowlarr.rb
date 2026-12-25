class Prowlarr < Formula
  desc "Prowlarr from the terminal"
  homepage "https://github.com/seferino-fernandez/prowlarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.2.0/prowlarr-aarch64-apple-darwin.tar.gz"
      sha256 "997d54e884f757bc23da988d7f4611e475e6c816ab5d0602b4af420471d227dd"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.2.0/prowlarr-x86_64-apple-darwin.tar.gz"
      sha256 "f4b594c840ba50e31b53e25ae0a65bdd2007592cd1c0c67fad31b05e41df0386"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.2.0/prowlarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95c59ffdad0867dbb1da84cfc2bfa679dd6e2c39d2271793d743ae535561b206"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.2.0/prowlarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "277379b65675e3dd209909e29260b339fa7b9796bd236b18cad26c74848ede72"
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
