class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.7/microclaw-1.8.7-aarch64-apple-darwin.tar.gz"
      sha256 "fa22a4a527f14b3e69c5498c9900e162506f58acd424b13fe580e739e5ebfdde"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.7/microclaw-1.8.7-x86_64-apple-darwin.tar.gz"
      sha256 "3609175965b58f55badebaf4459c23860cda8be6d8acc6ce958274d2a1dd8ba9"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
