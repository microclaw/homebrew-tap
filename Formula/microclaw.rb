class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.4.1/microclaw-1.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "d35d88aa3837758e10e3fe25b0dd6c4dee2d837b08d12189d71504b0280c948a"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.4.1/microclaw-1.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "a66923f19fb14811b87e511f9290b66ac0c9a590bfe356fe0789058b613faaa4"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
