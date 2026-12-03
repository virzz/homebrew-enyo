class Enyo < Formula
  desc "Cyber Swiss Army Knife for terminal"
  homepage "https://github.com/virzz/enyo-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/enyo-rs/releases/download/v0.1.7/enyo-darwin-arm64.tar.gz"
    sha256 "da8c5c67fa6576558d9d2035e722bf22de808b45f4f8b3e1bd9e3892ba7b9992"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/enyo-rs/releases/download/v0.1.7/enyo-linux-amd64.tar.gz"
    sha256 "7c2f4e86e5da01a2037178dbdbae27db2e9c2ffb4ec74d92368f0cf366ca84c1"
  else
    odie "enyo does not provide Intel macOS binaries; build from source: https://github.com/virzz/enyo-rs"
  end

  def install
    bin.install "enyo"

    generate_completions_from_executable(bin/"enyo", "completion")
  end

  test do
    assert_match "enyo", shell_output("#{bin}/enyo --version")
  end
end
