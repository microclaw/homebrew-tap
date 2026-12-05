class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.5/microclaw-1.8.5-aarch64-apple-darwin.tar.gz"
      sha256 "6c84f864c2da47f05d36e0e1ea87383ae5700f3ec59b8d144035e22f0a6d4911"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.5/microclaw-1.8.5-x86_64-apple-darwin.tar.gz"
      sha256 "179bb71bda0acdfcecf862f45e1fc419d7086358646542f73100745c764f8839"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
