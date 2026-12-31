class Sabnzbd < Formula
  desc "SABnzbd from the terminal"
  homepage "https://github.com/seferino-fernandez/sabnzbd-rs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.4.0/sabnzbd-aarch64-apple-darwin.tar.gz"
      sha256 "34b5898af7188857b3cf9c9f21f2fbc34b5ef0d66b76cace9d5ffea0b3772841"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.4.0/sabnzbd-x86_64-apple-darwin.tar.gz"
      sha256 "f5b06f3a24e6a2ee278d4bc8231272e0c0c05a830b93d0f6edb61d0872ef7e75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.4.0/sabnzbd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7bb1cf9da2505a587061a34119f53ecad995e19f9a9d58f73ef3a4bb0c7a6a07"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/sabnzbd-rs/releases/download/v0.4.0/sabnzbd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e225e80f8bca6985a06a3c602664fbe2ca3fee411734c89ab6808581b1b5f98b"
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
