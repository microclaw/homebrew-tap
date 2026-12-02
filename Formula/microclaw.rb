class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.6/microclaw-1.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "1dbd616748a91e2039265e324109d0f8d0f024f52812d6c4a0375c099a34b41e"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.6/microclaw-1.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "3386582eadb409726f8720dc422958a7d185938c53f86cba72fcb0748ec6fa06"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
