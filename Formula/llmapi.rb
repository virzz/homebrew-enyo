class Llmapi < Formula
  desc "Multi-provider LLM API protocol conversion proxy"
  homepage "https://github.com/virzz/llmapi-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.13/llmapi-darwin-arm64.tar.gz"
    sha256 "7c9a3e2a9dea80212083c4582abc158649119d8bca9ba726df8e76292aac2187"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.13/llmapi-darwin-amd64.tar.gz"
    sha256 "459129e9dc9a319adfa1782647fbe489c7322ac98621d989ad31c7dc2dec97c0"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.13/llmapi-linux-amd64.tar.gz"
    sha256 "2c08dc3bde5ce416513f44f52dc097ee96185241c3dd7ad83e9d15a38b2dc725"
  end

  def install
    bin.install "llmapi"
  end

  test do
    assert_match "Start the HTTP server", shell_output("#{bin}/llmapi --help")
  end
end
