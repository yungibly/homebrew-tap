class Qpic < Formula
  desc "Terminal image viewer you zoom and pan with the mouse"
  homepage "https://github.com/yungibly/qpic"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungibly/qpic/releases/download/v0.3.0/qpic-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "5fc1a7433a93cdaf6372d675f03ae0de547450e19679b339d5ac287ceeecefd7"
    end
    on_intel do
      url "https://github.com/yungibly/qpic/releases/download/v0.3.0/qpic-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "b0894f0c64d7a05a17a7afbb7925c48aa4a99ecd6247b6dd36b8db02ed22ca6c"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/yungibly/qpic/releases/download/v0.3.0/qpic-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "93f577915132ac66c816feb59669f42a5f352e93200d525aa0c411703270f160"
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
