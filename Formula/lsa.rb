class Lsa < Formula
  desc "ls, augmented: colors, icons, and inline image thumbnails"
  homepage "https://github.com/yungibly/lsa"
  version "0.9.0"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/yungibly/lsa/releases/download/v0.9.0/lsa-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "83555eb87a09bd7ab04cd428a1c42f61cad90765437a9a92b65b3348d1c25027"
    end
    on_intel do
      url "https://github.com/yungibly/lsa/releases/download/v0.9.0/lsa-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "e093f6928ecd493f1b78d1966416157e6cd9a288866b0abbaef37572253f5baf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungibly/lsa/releases/download/v0.9.0/lsa-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "046ab15525c86cce878ae4b79527ba22625627899958c4d7c06dfa72182fd021"
    end
    on_intel do
      url "https://github.com/yungibly/lsa/releases/download/v0.9.0/lsa-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac4ca6ba8efdddde17a7a205b855df60127471d94b0d16440ca504bd05650e2e"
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
