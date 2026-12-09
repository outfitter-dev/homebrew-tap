class Skillset < Formula
  desc "Source-first compiler for provider-native agent loadouts"
  homepage "https://github.com/outfitter-dev/skillset"
  url "https://github.com/outfitter-dev/skillset/releases/download/v0.33.0/skillset-v0.33.0-darwin-arm64.tar.gz"
  sha256 "798ce09e41b63cfb8e30b40e80a6bdc1c3f649038140cd2aaec3c9e95335ed4f"
  license "MIT"

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/skillset-0.33.0"
    sha256                               arm64_tahoe: "84a676a31a25b1412350fe9399d24e4c61d36af3b4877c73518cf82b4eeb3053"
    sha256 cellar: :any_skip_relocation, sequoia:     "5dc7f004b64fdd7ca316061c45af57ffd775ec56b198fce31bfd88c8523cc97a"
  end
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/outfitter-dev/skillset/releases/download/v0.33.0/skillset-v0.33.0-darwin-x64.tar.gz"
      sha256 "3ccb3a078d3148206c60d2779599340528f6158d69f8d112b693ec624a841532"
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
