class Dispatch < Formula
  desc "Local and remote agent control plane backed by Rex"
  homepage "https://github.com/outfitter-dev/dispatch"
  license "MIT"

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/dispatch-0.14.2"
    sha256 cellar: :any,                 arm64_tahoe:  "fbd328da3237cea568f140a2837f4e5c54c1d503ab547fa0f14debce02ed072d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "442276bee6fa6dcaef35bbeaa883b26475bda51a1fe4ab9391ad4a06fc62b029"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5c549dbfeeee4716f40f102b97b4715d8a4f4cdff997e03f91fff6d00a528f87"
  end

  depends_on "bun"

  on_macos do
    depends_on "coreutils"

    on_arm do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.2/dispatch-v0.14.2-darwin-arm64.tar.gz"
      sha256 "94867d57b9a1c6469732b6a0ea9b13a6c154fe575bb55aca8be3c0f68aa1a0a2"
    end
    on_intel do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.2/dispatch-v0.14.2-darwin-x64.tar.gz"
      sha256 "bacca7d3d5dac3186272c9003c2e67a6507ee284208526478a65ed84e969b923"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.2/dispatch-v0.14.2-linux-arm64.tar.gz"
      sha256 "25b201fe7d56d503cedde866d92cb9994dae4e3a23b6f4bb8bbc1f8380ad70b1"
    end
    on_intel do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.2/dispatch-v0.14.2-linux-x64.tar.gz"
      sha256 "4f922d1e993984d8d557a06768584f73593c25fd5e1041a32ec71b0f82c8505d"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/dispatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dispatch --version")
    assert_match "Usage: dispatch", shell_output("#{bin}/dispatch --help")
  end
end
