class Trails < Formula
  desc "Agent-native, contract-first TypeScript framework"
  homepage "https://github.com/outfitter-dev/trails"
  license "MIT"
  # Keep this scheme after the reset from 1.0.0-beta to 0.2.0.
  version_scheme 1

  depends_on "bun"

  on_macos do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.6.0/trails-v0.6.0-darwin-arm64.tar.gz"
      sha256 "03d274c5953c03f80f93a056a7a034d4d0570ae10c601d7acd288cca9244ee19"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.6.0/trails-v0.6.0-darwin-x64.tar.gz"
      sha256 "f7c8f72fda67d8a54c355547aa743e1f74db985577d60f5ebe40796a8d04bd7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.6.0/trails-v0.6.0-linux-arm64.tar.gz"
      sha256 "9f86ea2c4ae33e07304c68d72a2530842427934f6eff8e24aa32abaed70fe31f"
    end
    on_intel do
      url "https://github.com/outfitter-dev/trails/releases/download/v0.6.0/trails-v0.6.0-linux-x64.tar.gz"
      sha256 "d474f5b7969d3353d421c2d0e28c853305111e8dc9c8033991e2f355884deb58"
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
