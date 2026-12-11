class Llmapi < Formula
  desc "Multi-provider LLM API protocol conversion proxy"
  homepage "https://github.com/virzz/llmapi-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.15/llmapi-darwin-arm64.tar.gz"
    sha256 "e4ef274e2047a3ed4b9ed70d5a80b0381ba38fb7176429ce1e59d42b82b2ff82"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.15/llmapi-darwin-amd64.tar.gz"
    sha256 "9d15ee266a12cf0101f865c6d41fd73d5df7d68c267e30cfe53c54cb6d4021fe"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.15/llmapi-linux-amd64.tar.gz"
    sha256 "f5f1f62da217c0add6a143559fcc856ce2de2fdd25c57dd973a3df78e941ebb7"
  end

  def install
    bin.install "llmapi"
  end

  test do
    assert_match "Start the HTTP server", shell_output("#{bin}/llmapi --help")
  end
end
