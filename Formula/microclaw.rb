class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.7.0/microclaw-1.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "e40a10eedd6c7e812919cb2db3798f64ccba4112eca63ea4e63a7d6194545334"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.7.0/microclaw-1.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "35369b6ed4152fc1838f7dfd048b4e1995914535afa08d853063c75a8ae4971f"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
