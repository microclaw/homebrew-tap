class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.1/microclaw-1.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "f83d909429ba570bca36b7ebf01ee4465835093f92e9d1637b624287858a9025"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.1/microclaw-1.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "5c5179f939932945bceb3a713e25cf5a014809d916f9969e853762b794a95a3f"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
