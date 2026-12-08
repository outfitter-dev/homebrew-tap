class Ropes < Formula
  class LinuxX64Sse42Requirement < Requirement
    fatal true

    satisfy(build_env: false) { Hardware::CPU.sse4_2? }

    def message
      "The Ropes Linux x64 executable requires a CPU with SSE4.2 support."
    end
  end

  desc "Repository quality checks, tool configuration, and shared presets"
  homepage "https://github.com/outfitter-dev/ropes"
  url "https://github.com/outfitter-dev/ropes/releases/download/v0.2.0/ropes-0.2.0-darwin-arm64.tar.gz"
  sha256 "6a7708b5c5dee40513e4f848639e8b23b24afa6c0bc99050ff58d22adcf50603"
  license "MIT"

  bottle do
    root_url "https://github.com/outfitter-dev/homebrew-tap/releases/download/ropes-0.2.0"
    sha256                               arm64_tahoe:  "e892ff2178af82206a54f978bb0369a078e65ec56c8b5fa7228d453b22e5e956"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "50c4ed710a71843bf8d10a29a9734777739a36a9a5ddb9c269093dbc1552803d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c790fff5e2034a522fd439de2ee20e544badad40b320cc3520afd14145ef22e4"
  end

  on_macos do
    depends_on arch: :arm64

    # Keep the smoke test on the engine range supported by this Ropes release.
    resource "rumdl-test" do
      url "https://github.com/rvben/rumdl/releases/download/v0.3.5/rumdl-v0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "7caeb6c0264970479c0c0185c936463255b7b6048e675a647dfbebab337f91fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outfitter-dev/ropes/releases/download/v0.2.0/ropes-0.2.0-linux-arm64.tar.gz"
      sha256 "a55e4154048e214921e25fed298659b0f7a445aee68f9bb429b77ada505e681a"
    end
    on_intel do
      url "https://github.com/outfitter-dev/ropes/releases/download/v0.2.0/ropes-0.2.0-linux-x64.tar.gz"
      sha256 "041938afca178ae6443a7397d3d529aafe0dfefea9c22feb50feb39a29a9d63a"
      depends_on LinuxX64Sse42Requirement
    end

    resource "rumdl-test" do
      on_arm do
        url "https://github.com/rvben/rumdl/releases/download/v0.3.5/rumdl-v0.3.5-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "3adec6780fe6e2295d634ff06601104e3e775005cdf98dd19b1817711f801502"
      end
      on_intel do
        url "https://github.com/rvben/rumdl/releases/download/v0.3.5/rumdl-v0.3.5-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "1f7f569ce1978ec1ed21528234d01c9bd2041ed7265d2677f4d845177114f452"
      end
    end
  end

  def install
    bin.install "rope"
  end

  test do
    resource("rumdl-test").stage(testpath/"tools")
    ENV["PATH"] = [testpath/"tools", "/usr/bin", "/bin"].join(File::PATH_SEPARATOR)
    refute Utils.which("bun")
    assert_equal "rope #{version} (binary)", shell_output("#{bin}/rope --version").strip

    (testpath/"README.md").write "# Ropes smoke test\n\nThis Markdown file passes its checks.\n"
    system "git", "init", "--quiet"
    system "git", "add", "README.md"
    system "git", "-c", "user.name=Homebrew", "-c", "user.email=homebrew@example.com",
           "commit", "--quiet", "--message", "Seed fixture"
    system bin/"rope", "init", "--yes"

    result = JSON.parse(shell_output("#{bin}/rope check README.md --json"))
    assert_equal "clean", result.fetch("outcome")
    assert_equal ["passed"], result.fetch("steps").filter_map { |step| step["status"] if step["adapter"] == "rumdl" }
  end
end
