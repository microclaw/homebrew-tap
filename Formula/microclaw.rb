class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.4.0/microclaw-1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "ddbd49a3301156b59d07c28c966dcab6c829b8668054090d3ab1603216dd0512"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.4.0/microclaw-1.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "61a8ae0ce82b6521cd21f0abccef3b0ae62a6bd11a6fa2fa368e4c384b29fad7"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
