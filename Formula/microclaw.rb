class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.1.2/microclaw-1.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "dd17eef86e3519cbfeeb6403751ab5bbee277691ca3fb4bc4fa107840c62e0dd"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.1.2/microclaw-1.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "c9625518f46ce9ebf7ad3ea3744c3d128ea94f212659773cd79fe891166e3f7c"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
