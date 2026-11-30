class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.0.0/microclaw-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "ae2a7888e6d84565573dbf028ce53bdd7fc43fdb3dab3f76b6993ba2c1a92c73"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.0.0/microclaw-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "14bec3b19496c33c66a431950b7799f7efde14cf80ab1423bda849b99cece6a3"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
