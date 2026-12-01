class Llmapi < Formula
  desc "Multi-provider LLM API protocol conversion proxy"
  homepage "https://github.com/virzz/llmapi-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.10/llmapi-darwin-arm64.tar.gz"
    sha256 "c13b1f7faf1627b62944d92ea32ca395a0e98c717bae48e0202635d3b959bc85"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.10/llmapi-darwin-amd64.tar.gz"
    sha256 "89f6c4ae6e3c0a0cfbac6c2fa27f3e8fdf1c5cc15daed24aedfccbd91fd31c23"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/llmapi-rs/releases/download/v0.1.10/llmapi-linux-amd64.tar.gz"
    sha256 "3e3f6dee183100e2e1732f90b946dcab2b1140a2461d463edb4f95b078ca1a30"
  end

  def install
    bin.install "llmapi"
  end

  test do
    assert_match "Start the HTTP server", shell_output("#{bin}/llmapi --help")
  end
end
