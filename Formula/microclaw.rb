class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.1.0/microclaw-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "64e05e869431276b16f261f2aba19615658db19106e0d157952d664e432850b9"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.1.0/microclaw-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1d69dd8faa465a40ec641252b98d0a5530ea88f129446289dbd60a1d9010dd51"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
