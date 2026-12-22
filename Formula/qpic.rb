class Qpic < Formula
  desc "Terminal image viewer you zoom and pan with the mouse"
  homepage "https://github.com/yungibly/qpic"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungibly/qpic/releases/download/v0.4.0/qpic-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "dc8c1301ee74e7e905f786bd311c70d1db9440b635d6299c4f7f1f43053a9601"
    end
    on_intel do
      url "https://github.com/yungibly/qpic/releases/download/v0.4.0/qpic-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "eb3233526c1124f1bde696b418893d83be857c6fc468215915aaec26b289baed"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/yungibly/qpic/releases/download/v0.4.0/qpic-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d9a289af2fdf8d4994832950d8f5f0612f3be7bedcb39958979d17aba099355a"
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
