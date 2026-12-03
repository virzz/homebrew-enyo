class Enyo < Formula
  desc "Cyber Swiss Army Knife for terminal"
  homepage "https://github.com/virzz/enyo-rs"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/virzz/enyo-rs/releases/download/v0.1.5/enyo-darwin-arm64.tar.gz"
    sha256 "4bb83d419ecda75f067aa4ee1383d2afa0ea3c7d15b0e570f2ae255a23a66e9e"
  elsif OS.linux?
    depends_on arch: :x86_64
    url "https://github.com/virzz/enyo-rs/releases/download/v0.1.5/enyo-linux-amd64.tar.gz"
    sha256 "280e65cf4162101820bba1aab29ec27b98f83bc3358ea940825e496c64e94a87"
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
