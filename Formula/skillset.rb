class Skillset < Formula
  desc "Source-first compiler for provider-native agent loadouts"
  homepage "https://github.com/outfitter-dev/skillset"
  url "https://github.com/outfitter-dev/skillset/releases/download/v0.35.0/skillset-v0.35.0-darwin-arm64.tar.gz"
  sha256 "23817edca89160fcc0bd53e3fd8b3c79efcacdbbd52fd94a665ed443383a745d"
  license "MIT"

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/skillset-0.35.0"
    sha256                               arm64_tahoe: "5c65ddca1ed74c27adcdd5655b82a91577290d6aa80c168fbe92fd09baf266b1"
    sha256 cellar: :any_skip_relocation, sequoia:     "07ce257b9999df1d84e6569f01ac390d70607024ed55aad8d865bcf9888d724c"
  end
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
