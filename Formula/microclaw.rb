class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.5.0/microclaw-1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "9727bcc153c2cc26c7c7a2db106a1c92d0d0555f58ae3402cbb62d4fa00bcb16"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.5.0/microclaw-1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "c4e15c52d9888510f6cd2bcd362c159c11aaa0e0c051346637211cdf30237947"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
