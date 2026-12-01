class Skillset < Formula
  desc "Source-first compiler for provider-native agent loadouts"
  homepage "https://github.com/outfitter-dev/skillset"
  url "https://github.com/outfitter-dev/skillset/releases/download/v0.32.1/skillset-v0.32.1-darwin-arm64.tar.gz"
  sha256 "ff17c2c1c5a82eff2754f32f3d031de19a5045f4bac3c4738f2f0f200e1d1cce"
  license "MIT"
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/outfitter-dev/skillset/releases/download/v0.32.1/skillset-v0.32.1-darwin-x64.tar.gz"
      sha256 "38c043acd49682033dc6ffd6ea85b33debc263f671c84d835dc101ee4b3edb0d"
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
