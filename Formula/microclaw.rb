class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.3/microclaw-1.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "4b342d2e72a8d6796ca9f19e706a0084d66b32fe18becfae5c1ff3f160eb1a7a"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.3/microclaw-1.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "052ea3e256eff5c9068a879e670ffe3127a997bd2382eb379374a93bf089f697"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
