class Pica < Formula
  desc "Small terminal text editor with micro-style keys and live Markdown"
  homepage "https://github.com/yungibly/pica"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungibly/pica/releases/download/v0.4.0/pica-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "3ec94e352a30e9eb5e42900e52c00aa45747c6bbdb58de934be806e83bfa16f2"
    end
    on_intel do
      url "https://github.com/yungibly/pica/releases/download/v0.4.0/pica-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "327c900a1b3c435efcd5e1ce6b20efff4fb5cd51efa39bc62dc283dcacabc09f"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/yungibly/pica/releases/download/v0.4.0/pica-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6db1b103d9a6c4eaea299c1d3fffe6021836678716bdca2146770d31a9d0d276"
  end

  def install
    bin.install "pica"
    doc.install "README.md", "LICENSE"
    (pkgshare/"third_party").install "third_party/iterm2-themes", "third_party/rust"
  end

  test do
    assert_equal "pica #{version}\n", shell_output("#{bin}/pica --version")
    source = "# Homebrew\n\n- [ ] Keep source.\n"
    (testpath/"note.md").write(source)
    output = shell_output("#{bin}/pica --no-state --snapshot --theme dark #{testpath}/note.md")
    assert_match "Homebrew", output
    assert_equal source, (testpath/"note.md").read
    assert_match "Catppuccin Mocha", shell_output("#{bin}/pica --list-themes")
  end
end
