class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.6.0/microclaw-1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "c31df18d0a99326a9fbcb32dc28b7f6e7f7274d02141f554228b2ee4991a561b"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.6.0/microclaw-1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "c5768a577433dba9aa4e7007c979e464737de5bf436ba83fddda593da68d48b8"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
