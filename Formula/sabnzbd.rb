class Sabnzbd < Formula
  desc "SABnzbd from the terminal"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.0/sabnzbd-aarch64-apple-darwin.tar.gz"
      sha256 "3d2f60c770f1627cbaef84a1847efd75ffaba9eea84d8aed83db886b6f30e0ea"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.0/sabnzbd-x86_64-apple-darwin.tar.gz"
      sha256 "e0e4460dfca80dee33a036349b39d20b9fd767e034f01c66038aa269eeb899db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.0/sabnzbd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad8dbe56f079ae0806915583f6ab8f09d0856e4850bb35842b92ce8501dc9dfe"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.2.0/sabnzbd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22c8ec69f1cf8d7e52b49eac186d23a82f24a315ac3870dd52ae91a43e066ad5"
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
