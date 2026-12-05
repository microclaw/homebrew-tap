class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.6/microclaw-1.8.6-aarch64-apple-darwin.tar.gz"
      sha256 "7400a55103ab55cb17df8e46204d9d01245c10e176494a42a9c17b25110a6b1d"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.6/microclaw-1.8.6-x86_64-apple-darwin.tar.gz"
      sha256 "ee764df04ae9563b8d94452a2d226bfd2e22e86c4b3ab960e94faefbd96f5bca"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
