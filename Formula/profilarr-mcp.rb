class ProfilarrMcp < Formula
  desc "MCP server exposing the Profilarr API"
  homepage "https://github.com/seferino-fernandez/profilarr-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.0/profilarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "037430cbe1deeda914e186285486131e9290b3bb07196c5785a525e6f68163dd"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.0/profilarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "7537ac8d99708deb1a04a0696a6bb7b352fdc541337c6c9de91f74b1b62d9c61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.0/profilarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d6091096725a7e6344b22fd81b9b97456e5f3d1c2f044322a987ab7b177e116"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.2.0/profilarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "316e84e3943366a57e341c079cb617f86fff4484e00363740ac0378247b86a81"
    end
  end

  def install
    bin.install "profilarr-mcp"
    generate_completions_from_executable(bin/"profilarr-mcp", "completions")
    system bin/"profilarr-mcp", "man", man1
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/profilarr-mcp --version")
  end
end
