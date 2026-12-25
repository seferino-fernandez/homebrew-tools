class TruenasMcp < Formula
  desc "MCP server exposing the TrueNAS API"
  homepage "https://github.com/seferino-fernandez/truenas-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.2.0/truenas-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "9823bc3277c07c399dd1eacf5a3aec2ca80c8ac94d2625323225be93df1c8e87"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.2.0/truenas-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "2587b71b1c889cdb180e870b95a58cfc6bca9a5de189d4dba5b236bcf05ce81d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.2.0/truenas-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4e07ba812105f23c7e674c44af89f5fd6f565bce89365380a4e004cdc165363"
    end
    on_intel do
      url "https://github.com/seferino-fernandez/truenas-rs/releases/download/v0.2.0/truenas-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c9d99142e5a15782d573de22e5a3e3b06a5fdb50642cd45de5e9e2e2ae7503e"
    end
  end

  def install
    bin.install "truenas-mcp"
    generate_completions_from_executable(bin/"truenas-mcp", "completions")
    man_dir = buildpath/"man"
    system bin/"truenas-mcp", "man", man_dir
    man1.install Dir[man_dir/"*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/truenas-mcp --version")
  end
end
