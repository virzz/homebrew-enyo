class Llmapi < Formula
  desc "Multi-provider LLM API protocol conversion proxy"
  homepage "https://github.com/virzz/llmapi-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.14/llmapi-darwin-arm64.tar.gz"
    sha256 "e6ebb65abbb95328e7ab9eb7fdd19c8fa50d15d6f43c93a5c4d2de5b72bae158"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.14/llmapi-darwin-amd64.tar.gz"
    sha256 "e884f83c39520153e535704e6c7e41b8b05799f71127e6b6d46a44e5a48e2e8b"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.14/llmapi-linux-amd64.tar.gz"
    sha256 "23308c06fd98eab39e097cfdee1aabc7154b842e8324e7a9dc5dd70bfa245ca8"
  end

  def install
    bin.install "llmapi"
  end

  test do
    assert_match "Start the HTTP server", shell_output("#{bin}/llmapi --help")
  end
end
