class Dispatch < Formula
  desc "Local and remote agent control plane backed by Rex"
  homepage "https://github.com/outfitter-dev/dispatch"
  license "MIT"

  depends_on "bun"

  on_macos do
    depends_on "coreutils"

    on_arm do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.1/dispatch-v0.14.1-darwin-arm64.tar.gz"
      sha256 "c458e4001cae4c959965df63c5e8b3bf2efc6d9ae7fe951696e0887177499573"
    end
    on_intel do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.1/dispatch-v0.14.1-darwin-x64.tar.gz"
      sha256 "657c1ee65b5c5a08d2285a30bdda8da2a38de310a5ec8fbd996ce90638a00ade"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.1/dispatch-v0.14.1-linux-arm64.tar.gz"
      sha256 "73cd55c9cbc02758067b730437a39dd9bcfa02e4b709fd64e21fe8276a0c0fee"
    end
    on_intel do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.1/dispatch-v0.14.1-linux-x64.tar.gz"
      sha256 "6de5dec2c8795296da2eb2546e9e4047ef839346d154724212c7c134807ad983"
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
