class Llmapi < Formula
  desc "Multi-provider LLM API protocol conversion proxy"
  homepage "https://github.com/virzz/llmapi-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.12/llmapi-darwin-arm64.tar.gz"
    sha256 "8c9b553f6de16ad9fb14572603f2c4c332d894b404e65d87ec8c37dcc554c042"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.12/llmapi-darwin-amd64.tar.gz"
    sha256 "700c88e80207ec130cc476155330e2b7af0bb4313a5e5976e0ed6a14d1e31b6f"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.12/llmapi-linux-amd64.tar.gz"
    sha256 "124f070dcb1821dbeb19a0b8189dfe0209022789c8b09244864b2201023815db"
  end

  def install
    bin.install "llmapi"
  end

  test do
    assert_match "Start the HTTP server", shell_output("#{bin}/llmapi --help")
  end
end
