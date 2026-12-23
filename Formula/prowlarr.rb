class Prowlarr < Formula
  desc "Prowlarr from the terminal"
  homepage "https://github.com/seferino-fernandez/prowlarr-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.0/prowlarr-aarch64-apple-darwin.tar.gz"
      sha256 "b1545b2391ee94315d021a55bfd610ca619ec392cf4998b3c25542766948b6b1"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.0/prowlarr-x86_64-apple-darwin.tar.gz"
      sha256 "293f91410705c3af94f4ad9858ca702b7ec1b3e4efd461d567fbf0abfb115aba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.0/prowlarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2459c775a47eae9650c4c4d98e6d1a11b6d049d87dcea9de217c2e4fb5912cd3"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/prowlarr-rs/releases/download/v0.1.0/prowlarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc4c3b394bb08fa511c89660788da08f1dd6f247370bc905248bac332e924d7f"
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
