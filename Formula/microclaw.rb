class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.2/microclaw-1.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "41301df4ab1c63d912e1d853327be85c11f7eef447998ca51aa25ebde080b2c1"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.2/microclaw-1.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "6d2bddb1423b8f1017dd19dfe8bcb74b1558679f2181c13d5f02cf1e1de919a2"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
