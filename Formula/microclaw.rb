class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.0/microclaw-1.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "af4def41de85a6bf2ce914ad7472e3d9c47988fbcf54aa5d772b6bab2bc73e18"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.0/microclaw-1.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "5a2343f19cd5821d76d0cd23d4436416259297a22ba496d5a5b02c75f06383f8"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
