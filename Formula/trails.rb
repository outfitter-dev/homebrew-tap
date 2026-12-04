class Trails < Formula
  desc "Agent-native, contract-first TypeScript framework"
  homepage "https://github.com/outfitter-dev/trails"
  license "MIT"
  # Keep this scheme after the reset from 1.0.0-beta to 0.2.0.
  version_scheme 1

  depends_on "bun"

  on_macos do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.4.1/trails-v0.4.1-darwin-arm64.tar.gz"
      sha256 "8f7b27c6054e943a573c42a8c9f01465dfa4adc61cb35ca070f79ccff5965944"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.4.1/trails-v0.4.1-darwin-x64.tar.gz"
      sha256 "45084c9e668955d30d3cfcde5200451312d70de83ebf075f0e10bd740233e38a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.4.1/trails-v0.4.1-linux-arm64.tar.gz"
      sha256 "cc947019475cc34ba92959587c22310f588620dbe0a8dea32a0baea4e66aec37"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.4.1/trails-v0.4.1-linux-x64.tar.gz"
      sha256 "db883fd668480b1a2ab22123a4db7800dfedb615ffd3f2cf9bcdd27465b16344"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/trails"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trails --version")
    assert_match "Usage: trails", shell_output("#{bin}/trails --help")
  end
end
