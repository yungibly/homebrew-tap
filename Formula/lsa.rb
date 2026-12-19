class Lsa < Formula
  desc "ls, augmented: colors, icons, and inline image thumbnails"
  homepage "https://github.com/yungibly/lsa"
  version "0.8.0"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/yungibly/lsa/releases/download/v0.8.0/lsa-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "f65a642a81b4d945cb43dec8e6dc3a62a3ffe6bc88aeacec2135548dedf684ab"
    end
    on_intel do
      url "https://github.com/yungibly/lsa/releases/download/v0.8.0/lsa-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "6191c8fae3b680cee99782ed729b8dd664d0c134ceefaf1b3644742ef9dbea70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungibly/lsa/releases/download/v0.8.0/lsa-0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fbcf77b65243ed7b5867850313d7cf3b5b4a79fee59f630bcf7568f688b4c96d"
    end
    on_intel do
      url "https://github.com/yungibly/lsa/releases/download/v0.8.0/lsa-0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ea67274045eb8647bd852c795be826e3ce34d310dd5a0392ebff5522a0236729"
    end
  end

  def install
    bin.install "bin/lsa"
    doc.install "README.txt", "HELP.txt", "BUILD.txt"
  end

  test do
    assert_equal "lsa #{version}\n", shell_output("#{bin}/lsa --version")
    (testpath/"listing/folder").mkpath
    (testpath/"listing/photo.png").write "text fallback"
    assert_equal "folder\nphoto.png\n", shell_output("#{bin}/lsa #{testpath}/listing")
  end
end
