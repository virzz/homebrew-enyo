class Llmapi < Formula
  desc "Multi-provider LLM API protocol conversion proxy"
  homepage "https://github.com/virzz/llmapi-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.16/llmapi-darwin-arm64.tar.gz"
    sha256 "da24b1ca7a96c06c2608974a85e4cc8d6daabfc75f532e3ad463db4946613929"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.16/llmapi-darwin-amd64.tar.gz"
    sha256 "a45f65680e750f1fe745c573f773e8a28865c68cfcf896e50f49207e7ab823c1"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.16/llmapi-linux-amd64.tar.gz"
    sha256 "9acd3318e50e233b4235e40ec61016104d9ec9fd0ea1311eaa3169794166c30d"
  end

  def install
    bin.install "llmapi"
  end

  test do
    assert_match "Start the HTTP server", shell_output("#{bin}/llmapi --help")
  end
end
