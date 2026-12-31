class Sabnzbd < Formula
  desc "SABnzbd from the terminal"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.0/sabnzbd-aarch64-apple-darwin.tar.gz"
      sha256 "01a0f42c17ff0412b96c935eae0161fce5ef889f663ee4e2ab772fcdedc698c8"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.0/sabnzbd-x86_64-apple-darwin.tar.gz"
      sha256 "480a7376b05ea5875ee2a3b108e1c988b932f70825eb7000d9f352f93ada5c04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.0/sabnzbd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10c63e3001962b45410da4959d8db4ab5c32db530cbd32cca92b9575b700ad36"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.3.0/sabnzbd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a31bf640f0d206899a4fa5831f10e2bf40edcdec67127937f63f625295f2bd49"
    end
  end

  def install
    bin.install "sabnzbd"
    generate_completions_from_executable(bin/"sabnzbd", "completions")
    system bin/"sabnzbd", "man", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sabnzbd --version")
  end
end
