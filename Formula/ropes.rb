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
  version "0.2.0"
  sha256 "6a7708b5c5dee40513e4f848639e8b23b24afa6c0bc99050ff58d22adcf50603"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      depends_on "rumdl" => :test
    end
  end

  on_linux do
    depends_on "rumdl" => :test

    on_arm do
      url "https://github.com/outfitter-dev/ropes/releases/download/v0.2.0/ropes-0.2.0-linux-arm64.tar.gz"
      sha256 "a55e4154048e214921e25fed298659b0f7a445aee68f9bb429b77ada505e681a"
    end
    on_intel do
      url "https://github.com/outfitter-dev/ropes/releases/download/v0.2.0/ropes-0.2.0-linux-x64.tar.gz"
      sha256 "041938afca178ae6443a7397d3d529aafe0dfefea9c22feb50feb39a29a9d63a"
      depends_on LinuxX64Sse42Requirement
    end
  end

  def install
    bin.install "rope"
  end

  test do
    ENV["PATH"] = [formula_opt_bin("rumdl"), "/usr/bin", "/bin"].join(File::PATH_SEPARATOR)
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
