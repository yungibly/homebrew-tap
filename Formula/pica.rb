class Pica < Formula
  desc "Small terminal text editor with familiar keys, a file picker and live Markdown"
  homepage "https://github.com/yungibly/pica"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungibly/pica/releases/download/v0.5.0/pica-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "a87ee586af1f2c0646a63ee9380ee24f77442b63415f95812d1dc2d91a709393"
    end
    on_intel do
      url "https://github.com/yungibly/pica/releases/download/v0.5.0/pica-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "1d12e3dea9cf6f009d2e2da489cca682900f90b950eb8ce4ca4fd4d1b628ca54"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/yungibly/pica/releases/download/v0.5.0/pica-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "afc2b70cd4aa5e22bddd37de0327a65c4f5a0589e3011541c6c4931a85caecbc"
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
