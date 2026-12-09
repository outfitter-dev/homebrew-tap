class Dispatch < Formula
  desc "Local and remote agent control plane backed by Rex"
  homepage "https://github.com/outfitter-dev/dispatch"
  license "MIT"

  depends_on "bun"

  on_macos do
    depends_on "coreutils"

    on_arm do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.0/dispatch-v0.14.0-darwin-arm64.tar.gz"
      sha256 "02c98cabb2eb84a743da5f68279a9110c6076a2067083206ce90fcc25f32c97f"
    end
    on_intel do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.0/dispatch-v0.14.0-darwin-x64.tar.gz"
      sha256 "51b1b7334820de815df77a0fac5c3521f817775e42f3e059fcd5f54c0f564818"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.0/dispatch-v0.14.0-linux-arm64.tar.gz"
      sha256 "abc08fcc72486f7fbf703829249980dff9e9f1c46f2f5880f06916ab68d7d35a"
    end
    on_intel do
      url "https://github.com/outfitter-dev/dispatch/releases/download/v0.14.0/dispatch-v0.14.0-linux-x64.tar.gz"
      sha256 "4ba0adb1c6eb5dfdbe5e7ddca82bf9bd9696969cdd46e419ea7e2f42a1e29ae5"
    end
  end

  def install
    libexec.install Dir["*"]
    rm_r(libexec.glob("node_modules/@oxc-parser/binding-linux-*-musl")) if OS.linux?
    bin.install_symlink libexec/"bin/dispatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dispatch --version")
    assert_match "Usage: dispatch", shell_output("#{bin}/dispatch --help")
  end
end
