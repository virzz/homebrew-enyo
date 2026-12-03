class Llmapi < Formula
  desc "Multi-provider LLM API protocol conversion proxy"
  homepage "https://github.com/virzz/llmapi-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.11/llmapi-darwin-arm64.tar.gz"
    sha256 "e498dfdae1824c259b39d9919f0a63ca5cb2c98783242101337662667b0d281d"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.11/llmapi-darwin-amd64.tar.gz"
    sha256 "9f88b41e6909c9e17350a8d2fde43cd2b5d9bd6bdf958ca729bbd9a92239fc7a"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.11/llmapi-linux-amd64.tar.gz"
    sha256 "cc4bfebbf0121a76a5fad973d0178bfaec0aadf3c4a0b02fa6d41fb8f7c51392"
  end

  def install
    bin.install "llmapi"
  end

  test do
    assert_match "Start the HTTP server", shell_output("#{bin}/llmapi --help")
  end
end
