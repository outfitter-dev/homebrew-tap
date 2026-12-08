class Trails < Formula
  desc "Agent-native, contract-first TypeScript framework"
  homepage "https://github.com/outfitter-dev/trails"
  license "MIT"
  # Keep this scheme after the reset from 1.0.0-beta to 0.2.0.
  version_scheme 1

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/trails-0.6.0"
    sha256 cellar: :any,                 arm64_tahoe:  "91e4228b6af4542a9e97523ab121548240b3d4bf3960c9ce36b78562b5494ac8"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a31cfad87811519a54a0ab01e088296dda3db521f7b53b1abdf2b17a1d4b1e67"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "78b53d55549fd4e992aa79cd345f245e3d64b39c4b261b9ba1eda5dd533955d5"
  end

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
