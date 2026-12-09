class Trails < Formula
  desc "Agent-native, contract-first TypeScript framework"
  homepage "https://github.com/outfitter-dev/trails"
  license "MIT"
  # Keep this scheme after the reset from 1.0.0-beta to 0.2.0.
  version_scheme 1

  depends_on "bun"

  on_macos do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.7.0/trails-v0.7.0-darwin-arm64.tar.gz"
      sha256 "f498c92b9515e4e40542c7654cd1e55a7c67824574fe12efc6934af7347426b2"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.7.0/trails-v0.7.0-darwin-x64.tar.gz"
      sha256 "1a0f657652c9017829987e274af86183e9741f271ae1ea0bfc0a3142159e72c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.7.0/trails-v0.7.0-linux-arm64.tar.gz"
      sha256 "5c6094c2ed5606772edf04075e38269bd58d70f7e282405f1a334ffcad44285e"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.7.0/trails-v0.7.0-linux-x64.tar.gz"
      sha256 "8fcbe9eff18b0535b57bd5fa06b2edbe2b175a750a22c6ac4f3dd737ac68645a"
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
