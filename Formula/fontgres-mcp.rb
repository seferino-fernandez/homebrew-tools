class FontgresMcp < Formula
  desc "MCP server for querying installed fonts"
  homepage "https://github.com/seferino-fernandez/fontgres"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/seferino-fernandez/fontgres/releases/download/v0.4.1/fontgres-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "5a783888dd97be9207e0f0086bb050e298202f6ba4d8d361e462377d770e068a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/fontgres/releases/download/v0.4.1/fontgres-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "be1ae56d8aa1c443fd8d19855013267d3c00e30d630434b839b9772344368695"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/seferino-fernandez/fontgres/releases/download/v0.4.1/fontgres-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3a272a63ee920a87bbd85e2ccd3a2bb6f91fda0160c2d8e826f344949c76c285"
    end
    if Hardware::CPU.arm?
      url "https://github.com/seferino-fernandez/fontgres/releases/download/v0.4.1/fontgres-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bce9d7c99b57ea571f0c06630373780de080fd66339586c5c9842ced4f8f4cf1"
    end
  end

  def install
    bin.install "fontgres-mcp"
    generate_completions_from_executable(bin/"fontgres-mcp", "completions")
    system bin/"fontgres-mcp", "man", buildpath/"man"
    man1.install buildpath.glob("man/*.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fontgres-mcp --version")
  end
end
