class Trails < Formula
  desc "Agent-native, contract-first TypeScript framework"
  homepage "https://github.com/outfitter-dev/trails"
  license "MIT"
  # Keep this scheme after the reset from 1.0.0-beta to 0.2.0.
  version_scheme 1

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/trails-0.5.0"
    sha256 cellar: :any,                 arm64_tahoe:  "e2da547864f273abd5fa82564f56120489dd5cd104fa35418aabda06c8f2da4c"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "f5e79c09c7de670582e0989a665c38320503b4bc36c5a7cd3bcca61e3357442c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2b52d3d30a30390eb71e6a67df9cd32ceb2bb35e13954d88ab118ee5ce06f7ef"
  end

  depends_on "bun"

  on_macos do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.5.0/trails-v0.5.0-darwin-arm64.tar.gz"
      sha256 "102dea159049c6761c31f3b83b312d30538bc422d191694ee97c30767bb81e76"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.5.0/trails-v0.5.0-darwin-x64.tar.gz"
      sha256 "03d47ab856e8a49c35ae2e77aada9820c7b881350d93a5562aaca00bb16892be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.5.0/trails-v0.5.0-linux-arm64.tar.gz"
      sha256 "0d00b1fc16ea2d8b9c8f63fa92f36c38dc9939b1af62caca273b3692966352a0"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.5.0/trails-v0.5.0-linux-x64.tar.gz"
      sha256 "c4099800aed9c9bf20626493906aead2e30ac2131ce4ecb0f7b0cdc621b683e5"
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
