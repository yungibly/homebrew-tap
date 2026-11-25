class Qpic < Formula
  desc "Terminal image viewer you zoom and pan with the mouse"
  homepage "https://github.com/yungibly/qpic"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungibly/qpic/releases/download/v0.2.0/qpic-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "2d53267bbbc7d8bb0efde5a83044d2b8fe9280fc0a46ab8fe3ddd87f474aced6"
    end
    on_intel do
      url "https://github.com/yungibly/qpic/releases/download/v0.2.0/qpic-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "8601a98fe3144f789cd203fdb3b91d9637530ec25b2b46677778d0b0df46e351"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/yungibly/qpic/releases/download/v0.2.0/qpic-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "305d63143da3f426c569228deff832be1d719356efdb12bc55ffeae3404d961b"
  end

  def install
    bin.install "qpic"
    doc.install "README.md", "LICENSE"
    (pkgshare/"third_party").install "third_party/rust"
  end

  test do
    assert_equal "qpic #{version}\n", shell_output("#{bin}/qpic --version")
    assert_match "Usage: qpic", shell_output("#{bin}/qpic --help")
    assert_match "no images found", shell_output("#{bin}/qpic #{testpath} 2>&1", 1)
  end
end
