class Skillset < Formula
  desc "Source-first compiler for provider-native agent loadouts"
  homepage "https://github.com/outfitter-dev/skillset"
  url "https://github.com/outfitter-dev/skillset/releases/download/v0.34.0/skillset-v0.34.0-darwin-arm64.tar.gz"
  sha256 "a33933c8246bd30dfb1955c1585c895979f3bdc219d0d85c69c3c7ebeb602274"
  license "MIT"
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/outfitter-dev/skillset/releases/download/v0.34.0/skillset-v0.34.0-darwin-x64.tar.gz"
      sha256 "252ea78b2a8c26944c1e84648ec67403a3286c73d1b56f0cccc5ea75a23cb291"
    end
  end

  def install
    bin.install "skillset"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/skillset --version").strip
    output = shell_output("#{bin}/skillset lookup workspace --json")
    assert_match "\"command\":\"lookup\"", output
    assert_match "\"ok\":true", output
  end
end
