class Microclaw < Formula
  desc "Self-hosted Rust agent runtime with tools, memory, and scheduling"
  homepage "https://github.com/microclaw/microclaw"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.1/microclaw-1.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "0f8a278fbe3b333661b1bbb50aae39507d117c7ef26c4c012abf4a779ddeb8c9"
    else
      url "https://github.com/microclaw/microclaw/releases/download/v1.8.1/microclaw-1.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "b048572b2017db69519ddad4788eea99086b1b4b87d763dea6e7687ee0d4d71a"
    end
  end

  def install
    bin.install "microclaw"
  end

  test do
    assert_match "MicroClaw", shell_output("#{bin}/microclaw help")
  end
end
