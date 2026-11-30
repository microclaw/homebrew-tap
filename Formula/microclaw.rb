class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.1.1/microclaw-1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "17370173da177f135072a1861856f8797c35bcf27fe1fbfb7cd62835d94c2fd6"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.1.1/microclaw-1.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "f4fb5f6f8b5cc160f5cb9db2218ea35345d69574ee19e7c92d1f5260014ddb42"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
