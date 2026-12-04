class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.2/microclaw-1.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "85665ae28937a023267d3a66532d45b0ce1b931ef28f496848e8fb4712588a37"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.2/microclaw-1.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "406f1752922c2828f9249a1b2acd2df8a93c17d0e661d3161bea8dab695c0626"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
