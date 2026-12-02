class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.3.0/microclaw-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "0c7cc4171821fa60836544c2f006ead453d6b5331b77889abb2e74eca80c50f4"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.3.0/microclaw-1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "d4d6547e2f3cef0c96e9497ddbb4db6f4330a9eca2254b71d6c47abf3db9eaa8"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
