class Bazarr < Formula
  desc "Bazarr from the terminal"
  homepage "https://github.com/seferino-fernandez/bazarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.2.0/bazarr-aarch64-apple-darwin.tar.gz"
      sha256 "3f2635ea8e6bf0b064ed882527d83e231f61c0cc95548cf99939762f724a96a2"
    else
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.2.0/bazarr-x86_64-apple-darwin.tar.gz"
      sha256 "6cf973be197d8d1ba99f8c5db2a18f8bb8eb0e0a08743bc60ad90e5ccc8f9507"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.2.0/bazarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c64f7b83db8f4cb5dbd46a87e42fe2a22bd6ac363544b060b6fa8a028949f3a"
    else
      url "https://github.com/seferino-fernandez/bazarr-rs/releases/download/v0.2.0/bazarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "becb57945b51182558c4871e0f9189517e6284e8b237bd68a50348fcd3925142"
    end
  end

  def install
    bin.install "bazarr"
    generate_completions_from_executable(bin/"bazarr", "completions")
    system bin/"bazarr", "man", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bazarr --version")
  end
end
