class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.7.1/microclaw-1.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "75539067cf34ff8d7ab957742688e1f2c22e47c0c927ebf8d10cf6695b084ba6"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.7.1/microclaw-1.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "14ea39a9f8bea5d6c1e4e24b4d5abd69e84a63d5b2bce66be0b7795af7f27f79"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
