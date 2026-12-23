class ProfilarrMcp < Formula
  desc "MCP server exposing the Profilarr API"
  homepage "https://github.com/seferino-fernandez/profilarr-rs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.1/profilarr-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "a2faf1481fcd31ac05a8d2fa3fe26612740c37136de90d5776a5defcb846f706"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.1/profilarr-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "4dc11203211940111f32ae58ff38423189746a2eb1c51d2044ccd9fda5efa99a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.1/profilarr-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d339356baa08a681fb0fcc9b67068745d890714eb200d03e510244928edba33e"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/profilarr-rs/releases/download/v0.1.1/profilarr-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c0912213d8cd40e3e9606b7496ac98f6558dcff8f3b3a65b0ec509525492cec"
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
