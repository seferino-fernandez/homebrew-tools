class Sonarr < Formula
  desc "Sonarr from the terminal"
  homepage "https://github.com/seferino-fernandez/sonarr-rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.3.0/sonarr-aarch64-apple-darwin.tar.gz"
      sha256 "c6c3564742a394b0c9e2ba058952b7c4475db69790a7cec092c45267bdfe1563"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.3.0/sonarr-x86_64-apple-darwin.tar.gz"
      sha256 "e38b29fde7944d774da239a8f9452c28c6db1749034db1cfb814af5634941d6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.3.0/sonarr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3320235b380f1f038691166bafaa8bc60ec05f3042d3fac4cab50450d834bd9d"
    end

    on_intel do
      url "https://github.com/seferino-fernandez/sonarr-rs/releases/download/v0.3.0/sonarr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d2832e2b917a036b492ab2be7742dc60e05799db9ebaadd0c18320db3ccb564"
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
