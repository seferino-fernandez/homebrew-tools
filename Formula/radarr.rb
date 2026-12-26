class Radarr < Formula
  desc "Radarr from the terminal"
  homepage "https://github.com/seferino-fernandez/radarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.2.0/radarr-aarch64-apple-darwin.tar.gz"
      sha256 "f1c7c53d0669c4b2f8e73750afbdbda35f1011c97822eb3804f90f08f0804eee"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.2.0/radarr-x86_64-apple-darwin.tar.gz"
      sha256 "6073e5c8d0d048375fd069abd9035bb96555e48f3e013f210a679df01dfc3565"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.2.0/radarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edf8c4f0fb86226e34fdd6989c80ee5f9568cab8c060218e24a4bd679be655fa"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/radarr-rs/releases/download/v0.2.0/radarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0289e3be3449ba1d1cba75626ae0563c0e3198c7964c235dab929aace7c679ca"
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
