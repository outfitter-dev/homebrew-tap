class Trails < Formula
  desc "Agent-native, contract-first TypeScript framework"
  homepage "https://github.com/outfitter-dev/trails"
  license "MIT"
  # Keep this scheme after the reset from 1.0.0-beta to 0.2.0.
  version_scheme 1

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/trails-0.8.0"
    sha256 cellar: :any,                 arm64_tahoe:  "abca3bbb7e3573b66389565e2838671356b33076ed02cbf7866ab36d88808bc7"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "0342f4133569ee4717ad458b007f66d58e4b79f84992b37774c7a67d1dca8f5f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "059f1fe0625209de8fbf6cae5fee3e2fe53f650665e7efbd9732e915c271c4cf"
  end

  depends_on "bun"

  on_macos do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.8.0/trails-v0.8.0-darwin-arm64.tar.gz"
      sha256 "0201ebe78ecfbe3a743d428070a7e1472715d3778592cddd2fcc4142a6fbbf46"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.8.0/trails-v0.8.0-darwin-x64.tar.gz"
      sha256 "050c3767a9e26746afec1c8a204defffc2ff2c1d8b5d47e12dfd142269e280f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.8.0/trails-v0.8.0-linux-arm64.tar.gz"
      sha256 "5861ba801e5b93edac8160d4eee05f804c8d3f80e908460bded80eb803fd3232"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.8.0/trails-v0.8.0-linux-x64.tar.gz"
      sha256 "4feb50d6e03070dbf20d9883a1abb946b411d592ab753538b8bf9a82d234101f"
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
