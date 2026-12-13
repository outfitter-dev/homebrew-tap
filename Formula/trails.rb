class Trails < Formula
  desc "Agent-native, contract-first TypeScript framework"
  homepage "https://github.com/outfitter-dev/trails"
  license "MIT"
  # Keep this scheme after the reset from 1.0.0-beta to 0.2.0.
  version_scheme 1

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/trails-0.9.0"
    sha256 cellar: :any,                 arm64_tahoe:  "f74f065ca3f0cc46b928accc8bf146a6790d7dcf811c10e0f5675c86592796dd"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "766b4889d8a65c796fb905ae412e4d9b445c2661a040f3bef56f4e92b962a881"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "dc37446885edea0a8c39119b6cd6fec756af3305e8e78a30e87dcc30f779f5bd"
  end

  depends_on "bun"

  on_macos do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.9.0/trails-v0.9.0-darwin-arm64.tar.gz"
      sha256 "aa19cd498e17defd2bb120253c3fdf8def2a4b5529c92ce8e8340e4eda5a1260"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.9.0/trails-v0.9.0-darwin-x64.tar.gz"
      sha256 "0134a8d362be7d69e0a26aaebf564f07f85e89a28dd610847c5e0ee59fe81706"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.9.0/trails-v0.9.0-linux-arm64.tar.gz"
      sha256 "7cbf25d123f2c2e03a03b489dacaba6d2b1842fdbf71993488005eb5880dc3bd"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.9.0/trails-v0.9.0-linux-x64.tar.gz"
      sha256 "11e195684236648017449da11d4697f6ba225a16a6d634eb93623c6d7db1f99a"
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
