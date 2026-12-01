class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.5/microclaw-1.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "f94f4b1e70cfce1b28c11ac49bd8b107c5af26d970361d41b8b789062bb86d77"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.2.5/microclaw-1.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "08290a908aebeaead1728e65677e41a0d5917dcdc59bd61cfd9d59ae748f1d89"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
