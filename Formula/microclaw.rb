class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.0/microclaw-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "5bd232c781717d056846afc9e5e6680553dfaa725f99bfed9a7a5ade49a45318"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.0/microclaw-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "6ccbd38aa813a5d31dfa97e710c94703dd1330f28392ea1bc75089302a0475d4"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
