class Trails < Formula
  desc "Agent-native, contract-first TypeScript framework"
  homepage "https://github.com/outfitter-dev/trails"
  license "MIT"
  # Keep this scheme after the reset from 1.0.0-beta to 0.2.0.
  version_scheme 1

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/trails-0.4.1"
    sha256 cellar: :any,                 arm64_tahoe:  "69dfc9519ae42c0c6a799927f97177b194e56570ae08abcc3afb05c58beede93"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "57b39c5d8581c6e3830d1e973e40673243663822885a7fc9202da2645d8dcb6c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8b85bb733b91da295d350513a4001c7cd8137f2e457ae4c76cafeeb914fad865"
  end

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
