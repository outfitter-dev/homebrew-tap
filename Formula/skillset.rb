class Skillset < Formula
  desc "Source-first compiler for provider-native agent loadouts"
  homepage "https://github.com/outfitter-dev/skillset"
  url "https://github.com/outfitter-dev/skillset/releases/download/v0.35.0/skillset-v0.35.0-darwin-arm64.tar.gz"
  sha256 "23817edca89160fcc0bd53e3fd8b3c79efcacdbbd52fd94a665ed443383a745d"
  license "MIT"
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/outfitter-dev/skillset/releases/download/v0.35.0/skillset-v0.35.0-darwin-x64.tar.gz"
      sha256 "b5f2bce2d3261c932b5ca7d9677fa0e8fca7d3a24c5ed1f644c1f53daa474c67"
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
