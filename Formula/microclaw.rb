class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.3/microclaw-1.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "c1cef61ec18c1d0903eaa02260e0f5b57fa17f94de316aa9cc6614a96742744a"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.3/microclaw-1.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "35777bb226d4de28e234d5972e2b0dc1c4c1a4f76b336dcd82e1595b097f8fb0"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
